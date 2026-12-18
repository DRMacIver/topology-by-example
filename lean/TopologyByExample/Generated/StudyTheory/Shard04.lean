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
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalCharts
import TopologyByExample.ForbiddenTriples.LocalOrder
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcScattered
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CdhComponents
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactInterior
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HarvestedImplications
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HyperconnectedMetacompact
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LiphamObstructionsWave2
import TopologyByExample.Theorems.LocalArcCardinality
import TopologyByExample.Theorems.LocalBaseBounds
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalMoreObstructions
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyConnectedOrder
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.LocallyOneEuclideanConnected
import TopologyByExample.Theorems.LocallyPseudometrizableBaire
import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NoetherianAction
import TopologyByExample.Theorems.NoetherianCountability
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.NoetherianParacompact
import TopologyByExample.Theorems.NoetherianSemiregular
import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.NoetherianWellFiltered
import TopologyByExample.Theorems.NormalArcObstruction
import TopologyByExample.Theorems.NormalCountablyMetacompact
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.NormalParacompactScattered
import TopologyByExample.Theorems.OrderConnectedIntervals
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderSeqCompact
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathClasses
import TopologyByExample.Theorems.PathlessDegreeZero
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesGlue
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SigmaCompactZeroDimensional
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Shared study theory proof shard 04 (clauses 1384..1729)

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
namespace TopologyByExample.Generated.StudyTheory.Shard04
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1384 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_2 _ _ inferInstance hn)
private theorem clause1384 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.CompactTests.KOneHausdorff X) :=
  (Classical.em (TopologyByExample.KCSquare X)).elim (fun h0 ↦ Or.inr (@rule1384 X t h0)) Or.inl
private theorem satisfies1384 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨148, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1384 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1385 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_kcSquare
private theorem clause1385 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSquare X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.KCSquare X)).elim (fun h0 ↦ Or.inr (@rule1385 X t h0)) Or.inl
private theorem satisfies1385 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1385 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1386 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T182 _ _ inferInstance h2 hn)
private theorem clause1386 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSquare X) ∨ ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.KCSquare X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h1 ↦ Or.inr (@rule1386 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1386 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨148, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1386 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1387 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] (h2 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T313 _ _ inferInstance h2 hn)
private theorem clause1387 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSquare X) ∨ ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.KCSquare X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h1 ↦ Or.inr (@rule1387 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1387 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨148, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1387 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1388 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] [TopologyByExample.RadialMore.Weak X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T414 _ _ hn inferInstance inferInstance)
private theorem clause1388 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.KCSquare X) ∨ ¬(TopologyByExample.RadialMore.Weak X) ∨ (TopologyByExample.CompactTests.KThree X) :=
  (Classical.em (TopologyByExample.KCSquare X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.Weak X)).elim (fun h1 ↦ Or.inr (@rule1388 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1388 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨148, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1388 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1389 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn)
private theorem clause1389 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr (@rule1389 X t h0)) Or.inl
private theorem satisfies1389 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1389 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1390 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    LocallyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn)
private theorem clause1390 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr (@rule1390 X t h0)) Or.inl
private theorem satisfies1390 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1390 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1391 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1
private theorem clause1391 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ (TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr (@rule1391 X t h0)) Or.inl
private theorem satisfies1391 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1391 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1392 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T335 _ _ h1 h2 hn)
private theorem clause1392 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule1392 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1392 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1392 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1393 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T470 _ _ h1 hn inferInstance)
private theorem clause1393 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.MonotonicallyNormalSpace X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.MonotonicallyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule1393 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1393 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1393 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1394 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.Develop.Moore X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T653 _ _ h1 hn inferInstance)
private theorem clause1394 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.Develop.Moore X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h1 ↦ Or.inr (@rule1394 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1394 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1394 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1395 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h2 h6
private theorem clause1395 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule1395 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies1395 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause1395 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1396 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h2 h6
private theorem clause1396 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule1396 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies1396 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause1396 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1397 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_not_rigid h2 h6
private theorem clause1397 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.RigidSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h3 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h5 ↦ Or.inr (@rule1397 X t h0 h1 h2 h3 h4 h5)))) Or.inl)) Or.inl)) Or.inl)))) Or.inl
private theorem satisfies1397 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause1397 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1398 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1
private theorem clause1398 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LCOne (X)) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LCOne (X))).elim (fun h0 ↦ Or.inr (@rule1398 X t h0)) Or.inl
private theorem satisfies1398 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1398 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1399 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_one h1
private theorem clause1399 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LCOne (X)) ∨ (TopologyByExample.LocalHomotopy.SemiSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LCOne (X))).elim (fun h0 ↦ Or.inr (@rule1399 X t h0)) Or.inl
private theorem satisfies1399 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1399 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1400 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.SeparableCompression X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T320 _ _ h1 hn inferInstance)
private theorem clause1400 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.SeparableCompression X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SeparableCompression X)).elim (fun h1 ↦ Or.inr (@rule1400 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1400 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1400 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1401 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T621 _ _ h1 hn inferInstance)
private theorem clause1401 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1401 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1401 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1401 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1402 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.ProximalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T636 _ _ h1 hn inferInstance)
private theorem clause1402 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.ProximalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1402 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1402 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1402 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1403 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T638 _ _ h1 hn inferInstance)
private theorem clause1403 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1403 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1403 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1403 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1404 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T814 _ _ h1 hn inferInstance)
private theorem clause1404 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1404 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1404 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1404 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1405 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T339 _ _ h1 hn inferInstance)
private theorem clause1405 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.LocallyCountableSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1405 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1405 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1405 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1406 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T312 _ _ h1 hn inferInstance)
private theorem clause1406 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1406 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1406 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1406 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1407 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T469 _ _ h1 hn inferInstance)
private theorem clause1407 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1407 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1407 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1407 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1408 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T535 _ _ h1 hn inferInstance)
private theorem clause1408 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1408 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1408 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1408 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1409 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T581 _ _ h1 hn inferInstance)
private theorem clause1409 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.ShrinkingSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1409 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1409 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1409 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1410 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T295 _ _ h1 hn inferInstance)
private theorem clause1410 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1410 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1410 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1410 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1411 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T282 _ _ h1 hn inferInstance)
private theorem clause1411 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1411 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1411 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1411 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1412 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T564 _ _ h1 inferInstance hn)
private theorem clause1412 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1412 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1412 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1412 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1413 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallySeparatedSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T317 _ _ hn h1 inferInstance)
private theorem clause1413 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1413 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1413 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1413 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1414 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T819 _ _ hn h1 inferInstance)
private theorem clause1414 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1414 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1414 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1414 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1415 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T100 _ _ hn h1 inferInstance)
private theorem clause1415 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (BaireSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1415 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1415 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1415 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1416 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T490 _ _ hn h1 inferInstance)
private theorem clause1416 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1416 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1416 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1416 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1417 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T296 _ _ h1 hn inferInstance)
private theorem clause1417 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.LocallyPseudoMetrizableSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1417 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1417 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1417 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1418 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T153 _ _ h1 hn inferInstance)
private theorem clause1418 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1418 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1418 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1418 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1419 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T080 _ _ h1 hn inferInstance)
private theorem clause1419 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1419 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1419 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1419 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1420 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ProximalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T321 _ _ h1 hn inferInstance)
private theorem clause1420 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ProximalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1420 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1420 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1420 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1421 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T422 _ _ h1 hn inferInstance)
private theorem clause1421 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ShrinkingSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1421 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1421 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1421 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1422 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T146 _ _ h1 hn inferInstance)
private theorem clause1422 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1422 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1422 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1422 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1423 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T136 _ _ h1 hn inferInstance)
private theorem clause1423 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1423 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1423 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1423 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1424 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T244 _ _ h1 hn inferInstance)
private theorem clause1424 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1424 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1424 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1424 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1425 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T467 _ _ h1 inferInstance hn)
private theorem clause1425 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyContractibleSpace (X)) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.ZeroSetFSpace X) :=
  (Classical.em (LocallyContractibleSpace (X))).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1425 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1425 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨150, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1425 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1426 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1
private theorem clause1426 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim (fun h0 ↦ Or.inr (@rule1426 X t h0)) Or.inl
private theorem satisfies1426 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1426 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1427 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T416 _ _ hn h1 h2)
private theorem clause1427 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ ¬(PerfectlyNormalSpace X ∧ T1Space X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X ∧ T1Space X)).elim (fun h1 ↦ Or.inr (@rule1427 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1427 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨151, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1427 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1428 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace
private theorem clause1428 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(CountablyCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1428 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1428 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1428 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1429 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace
private theorem clause1429 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(TopologyByExample.CountablyMetacompactSpace X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyMetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1429 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1429 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1429 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1430 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
private theorem clause1430 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(TopologyByExample.CountablyParacompactSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1430 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1430 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1430 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1431 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace
private theorem clause1431 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1431 X t h0)) Or.inl
private theorem satisfies1431 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1431 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1432 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof
private theorem clause1432 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ (TopologyByExample.ParaLindelofSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1432 X t h0)) Or.inl
private theorem satisfies1432 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1432 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1433 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
private theorem clause1433 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr (@rule1433 X t h0)) Or.inl
private theorem satisfies1433 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1433 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1434 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
private theorem clause1434 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1434 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1434 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1434 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1435 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
private theorem clause1435 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(LindelofSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1435 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1435 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1435 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1436 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
private theorem clause1436 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(PerfectlyNormalSpace X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PerfectlyNormalSpace X)).elim (fun h1 ↦ Or.inr (@rule1436 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1436 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1436 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1437 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalMore.second_of_local
private theorem clause1437 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h2 ↦ Or.inr (@rule1437 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1437 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1437 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1438 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
private theorem clause1438 (X : Type u) [t : TopologicalSpace X] : ¬(LindelofSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (LindelofSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1438 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1438 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨152, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1438 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1439 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2
private theorem clause1439 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (FirstCountableTopology X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule1439 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1439 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1439 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1440 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc h1 h2
private theorem clause1440 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule1440 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1440 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1440 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1441 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1
private theorem clause1441 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(PreconnectedSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1441 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1441 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1441 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1442 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3
private theorem clause1442 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (SecondCountableTopology X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule1442 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1442 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1442 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1443 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h1
private theorem clause1443 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h1 ↦ Or.inr (@rule1443 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1443 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1443 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1444 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_exists_linearOrder h1
private theorem clause1444 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(CountablyCompactSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1444 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1444 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1444 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1445 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [ExtremallyDisconnected X] :
    DiscreteTopology X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology
private theorem clause1445 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(ExtremallyDisconnected X) ∨ (DiscreteTopology X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule1445 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1445 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1445 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1446 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    TotallySeparatedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_isMeagre_univ (not_not.1 h2)
private theorem clause1446 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (¬ IsMeagre (Set.univ : Set X)) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim Or.inl (fun h1 ↦ Or.inr (@rule1446 X t h0 h1)))) Or.inl
private theorem satisfies1446 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1446 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1447 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1
private theorem clause1447 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1447 X t h0)) Or.inl
private theorem satisfies1447 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1447 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1448 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.linearlyOrderable_aspherical h1
private theorem clause1448 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1448 X t h0)) Or.inl
private theorem satisfies1448 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1448 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1449 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace
private theorem clause1449 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1449 X t h0)) Or.inl
private theorem satisfies1449 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1449 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1450 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyMetacompactSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace
private theorem clause1450 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1450 X t h0)) Or.inl
private theorem satisfies1450 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1450 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1451 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyParacompactSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace
private theorem clause1451 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1451 X t h0)) Or.inl
private theorem satisfies1451 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1451 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1452 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1
private theorem clause1452 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.GeneralizedOrderedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1452 X t h0)) Or.inl
private theorem satisfies1452 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1452 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1453 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1
private theorem clause1453 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1453 X t h0)) Or.inl
private theorem satisfies1453 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1453 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1454 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1
private theorem clause1454 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1454 X t h0)) Or.inl
private theorem satisfies1454 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1454 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1455 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1
private theorem clause1455 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (T2Space X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1455 X t h0)) Or.inl
private theorem satisfies1455 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1455 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1456 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1
private theorem clause1456 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule1456 X t h0)) Or.inl
private theorem satisfies1456 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1456 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1457 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder h1
private theorem clause1457 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.PathPreconnectedSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PathPreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1457 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1457 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1457 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1458 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2
private theorem clause1458 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (FirstCountableTopology X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule1458 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1458 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1458 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1459 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.RigidSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace
private theorem clause1459 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h1 ↦ Or.inr (@rule1459 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1459 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1459 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1460 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable h1
private theorem clause1460 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule1460 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1460 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1460 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1461 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_orderTopology
private theorem clause1461 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1461 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1461 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨153, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1461 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1462 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
private theorem clause1462 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1462 X t h0)) Or.inl
private theorem satisfies1462 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1462 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1463 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2
private theorem clause1463 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule1463 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1463 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1463 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1464 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_locallyArcConnected_orderTopology
private theorem clause1464 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule1464 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1464 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1464 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1465 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_scatteredSpace
private theorem clause1465 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1465 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1465 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1465 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1466 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    TopologyByExample.EmbeddedArcs.of_local_arc
private theorem clause1466 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.EmbeddedArcs.Local X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1466 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1466 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1466 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1467 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T299 _ _ inferInstance hn inferInstance)
private theorem clause1467 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1467 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1467 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨154, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1467 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1468 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HomogeneousSpace X] [T2Space X] [LocallyCompactSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_cdh_bihomogeneous
private theorem clause1468 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(T2Space X) ∨ ¬(LocallyCompactSpace X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h4 ↦ Or.inr (@rule1468 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1468 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1468 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1469 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace
private theorem clause1469 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (TopologyByExample.CoreCompactSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1469 X t h0)) Or.inl
private theorem satisfies1469 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1469 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1470 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
private theorem clause1470 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1470 X t h0)) Or.inl
private theorem satisfies1470 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1470 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1471 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
private theorem clause1471 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule1471 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1471 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1471 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1472 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_t2_punctiform_totallyDisconnected
private theorem clause1472 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h2 ↦ Or.inr (@rule1472 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1472 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1472 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1473 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered
private theorem clause1473 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ (BaireSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1473 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1473 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1473 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1474 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    CompactSpace X :=
    TopologyByExample.HomeoGroups.compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
private theorem clause1474 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyCompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (CompactSpace X) :=
  (Classical.em (LocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule1474 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1474 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨155, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1474 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1475 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
private theorem clause1475 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule1475 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1475 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1475 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1476 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_cdh_noIsolatedPoint_homogeneous h4
private theorem clause1476 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h3 ↦ Or.inr (@rule1476 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1476 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1476 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1477 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact
private theorem clause1477 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule1477 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1477 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1477 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1478 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HasCountableDispersionSet X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
private theorem clause1478 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ ¬(T1Space X) ∨ ¬(Nontrivial X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (Nontrivial X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h4 ↦ Or.inr (@rule1478 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1478 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1478 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1479 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_local
private theorem clause1479 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1479 X t h0)) Or.inl
private theorem satisfies1479 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1479 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1480 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology
private theorem clause1480 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (LocallyCompactSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule1480 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1480 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1480 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1481 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyConnectedSpace
private theorem clause1481 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1481 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1481 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1481 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1482 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace
private theorem clause1482 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1482 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1482 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1482 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1483 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.LocalBaseBounds.extremallyDisconnected
private theorem clause1483 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1483 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1483 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1483 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1484 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
private theorem clause1484 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1484 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1484 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1484 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1485 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
private theorem clause1485 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1485 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1485 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1485 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1486 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional
private theorem clause1486 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1486 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1486 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1486 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1487 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase
private theorem clause1487 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1487 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1487 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1487 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1488 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof
private theorem clause1488 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(LindelofSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr (@rule1488 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1488 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1488 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1489 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable
private theorem clause1489 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyConnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (LocallyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr (@rule1489 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1489 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨156, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1489 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1490 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1
private theorem clause1490 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∨ (LocallyContractibleSpace (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LocalContractible (X))).elim (fun h0 ↦ Or.inr (@rule1490 X t h0)) Or.inl
private theorem satisfies1490 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1490 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1491 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1
private theorem clause1491 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∨ (TopologyByExample.LocalHomotopy.LocalSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LocalContractible (X))).elim (fun h0 ↦ Or.inr (@rule1491 X t h0)) Or.inl
private theorem satisfies1491 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1491 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1492 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_local h1
private theorem clause1492 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∨ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LocalContractible (X))).elim (fun h0 ↦ Or.inr (@rule1492 X t h0)) Or.inl
private theorem satisfies1492 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨157, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1492 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1493 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.LocallyCountableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SatN.mk_le_continuum_of_countableSpread
private theorem clause1493 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSpread X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CountableSpread X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule1493 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1493 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1493 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1494 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [FirstCountableTopology X] [RegularSpace X] [T2Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_locally_countable
private theorem clause1494 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(FirstCountableTopology X) ∨ ¬(RegularSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h3 ↦ Or.inr (@rule1494 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1494 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1494 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1495 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] :
    Countable X :=
    TopologyByExample.LocallyCountableSpace.countable
private theorem clause1495 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(LindelofSpace X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule1495 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1495 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1495 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1496 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_countable_metrizable
private theorem clause1496 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1496 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1496 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1496 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1497 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace h1
private theorem clause1497 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule1497 X t h0 h1)) Or.inl))
private theorem satisfies1497 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨158, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1497 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1498 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [ParacompactSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace
private theorem clause1498 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(ParacompactSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteNetwork X) :=
  (Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1498 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1498 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨158, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1498 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1499 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_locallyCountable
private theorem clause1499 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyCountableSpace X) ∨ ¬(T1Space X) ∨ (∀ x : X, IsGδ ({x} : Set X)) :=
  (Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1499 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1499 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1499 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1500 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc
private theorem clause1500 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ (TopologyByExample.LocallyArcConnectedSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr (@rule1500 X t h0)) Or.inl
private theorem satisfies1500 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1500 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1501 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1
private theorem clause1501 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr (@rule1501 X t h0)) Or.inl
private theorem satisfies1501 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1501 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1502 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T357 _ _ hn inferInstance inferInstance)
private theorem clause1502 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Alpha.Space .two X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1502 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1502 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1502 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1503 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T269 _ _ hn inferInstance inferInstance)
private theorem clause1503 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1503 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1503 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1503 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1504 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T382 _ _ inferInstance hn inferInstance)
private theorem clause1504 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1504 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1504 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1504 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1505 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T174 _ _ inferInstance inferInstance hn)
private theorem clause1505 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (T25Space X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1505 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1505 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1505 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1506 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialMore.Weak X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T573 _ _ inferInstance inferInstance hn)
private theorem clause1506 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.EmbeddedArcs.Local X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.RadialMore.Weak X) :=
  (Classical.em (TopologyByExample.EmbeddedArcs.Local X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1506 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1506 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨159, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1506 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1507 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)
private theorem clause1507 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr (@rule1507 X t h0)) Or.inl
private theorem satisfies1507 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1507 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1508 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1
private theorem clause1508 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr (@rule1508 X t h0)) Or.inl
private theorem satisfies1508 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1508 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1509 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_2 _ _ h1 hn)
private theorem clause1509 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr (@rule1509 X t h0)) Or.inl
private theorem satisfies1509 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1509 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1510 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.RealVectorTopologySpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T212 _ _ h1 inferInstance hn)
private theorem clause1510 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1510 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1510 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1510 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1511 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T631 _ _ hn h1 inferInstance)
private theorem clause1511 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1511 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1511 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1511 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1512 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T515 _ _ h1 hn inferInstance)
private theorem clause1512 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable true X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1512 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1512 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨160, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1512 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1513 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn)
private theorem clause1513 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr (@rule1513 X t h0)) Or.inl
private theorem satisfies1513 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1513 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1514 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1
private theorem clause1514 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr (@rule1514 X t h0)) Or.inl
private theorem satisfies1514 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1514 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1515 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_4 _ _ h1 hn)
private theorem clause1515 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr (@rule1515 X t h0)) Or.inl
private theorem satisfies1515 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1515 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1516 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) (h2 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T640 _ _ h1 h2 hn)
private theorem clause1516 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1516 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1516 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1516 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1517 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologyByExample.RealVectorTopologySpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T083 _ _ h1 inferInstance hn)
private theorem clause1517 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1517 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1517 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1517 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1518 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T673 _ _ h1 inferInstance hn)
private theorem clause1518 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(SecondCountableTopology X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule1518 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1518 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1518 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1519 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T682 _ _ hn h1 inferInstance)
private theorem clause1519 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule1519 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1519 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1519 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1520 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T487 _ _ h1 hn inferInstance)
private theorem clause1520 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TopologyByExample.CoverGames.SigmaRelative X) ∨ (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.SigmaRelative X)).elim (fun h1 ↦ Or.inr (@rule1520 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1520 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1520 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1521 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T334 _ _ hn h1 inferInstance)
private theorem clause1521 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(SpectralSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1521 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1521 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1521 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1522 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T539 _ _ hn h1 inferInstance)
private theorem clause1522 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1522 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1522 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1522 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1523 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T536 _ _ h1 hn inferInstance)
private theorem clause1523 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1523 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1523 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1523 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1524 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T534 _ _ h1 hn inferInstance)
private theorem clause1524 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Variable false X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1524 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1524 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨161, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1524 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1525 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov
private theorem clause1525 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr (@rule1525 X t h0)) Or.inl
private theorem satisfies1525 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1525 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1526 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable
private theorem clause1526 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (TopologyByExample.LocallyCountableSpace X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr (@rule1526 X t h0)) Or.inl
private theorem satisfies1526 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1526 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1527 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober
private theorem clause1527 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr (@rule1527 X t h0)) Or.inl
private theorem satisfies1527 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1527 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1528 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.locally_finite
private theorem clause1528 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr (@rule1528 X t h0)) Or.inl
private theorem satisfies1528 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1528 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1529 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [R0Space X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T528 _ _ inferInstance inferInstance hn)
private theorem clause1529 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ ¬(R0Space X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule1529 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1529 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1529 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1530 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T856 _ _ inferInstance hn inferInstance)
private theorem clause1530 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyFiniteSpace X) ∨ ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.LocallyFiniteSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeaklyInfiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1530 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1530 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨162, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1530 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1531 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1
private theorem clause1531 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ (TopologyByExample.LocalModels.Fixed true X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h0 ↦ Or.inr (@rule1531 X t h0)) Or.inl
private theorem satisfies1531 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1531 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1532 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T303 _ _ h1 h2 hn)
private theorem clause1532 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .current X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .current X)).elim (fun h1 ↦ Or.inr (@rule1532 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1532 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨163, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1532 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1533 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T465 _ _ h1 inferInstance hn)
private theorem clause1533 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ ¬(SecondCountableTopology X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule1533 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1533 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨163, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1533 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1534 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T620 _ _ hn h1 inferInstance)
private theorem clause1534 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ ¬(T2Space X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule1534 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1534 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨163, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1534 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1535 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T151 _ _ h1 hn inferInstance)
private theorem clause1535 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (R1Space X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1535 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1535 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨163, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1535 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1536 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober
private theorem clause1536 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyHausdorffSpace X) ∨ (QuasiSober X) :=
  (Classical.em (TopologyByExample.LocallyHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule1536 X t h0)) Or.inl
private theorem satisfies1536 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1536 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1537 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1
private theorem clause1537 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyHausdorffSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.LocallyHausdorffSpace X)).elim (fun h0 ↦ Or.inr (@rule1537 X t h0)) Or.inl
private theorem satisfies1537 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1537 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1538 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable
private theorem clause1538 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1538 X t h0)) Or.inl
private theorem satisfies1538 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1538 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1539 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff
private theorem clause1539 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1539 X t h0)) Or.inl
private theorem satisfies1539 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1539 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1540 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable
private theorem clause1540 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ (TopologyByExample.LocallyPseudoMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1540 X t h0)) Or.inl
private theorem satisfies1540 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1540 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1541 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T477 _ _ inferInstance h2 hn)
private theorem clause1541 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1541 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1541 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨165, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1541 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1542 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T157 _ _ inferInstance inferInstance hn)
private theorem clause1542 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyMetrizableSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (T25Space X) :=
  (Classical.em (TopologyByExample.LocallyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1542 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1542 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨165, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1542 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1543 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Fixed.variable h1
private theorem clause1543 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (TopologyByExample.LocalModels.Variable true X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr (@rule1543 X t h0)) Or.inl
private theorem satisfies1543 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1543 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1544 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T681 _ _ hn h1 h2)
private theorem clause1544 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1544 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1544 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1544 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1545 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T592 _ _ hn h1 h2)
private theorem clause1545 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1545 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1545 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1545 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1546 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T705 _ _ hn h1 h2)
private theorem clause1546 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1546 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1546 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1546 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1547 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T761 _ _ h1 h2 hn)
private theorem clause1547 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1547 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1547 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1547 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1548 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T742 _ _ h1 h2 hn)
private theorem clause1548 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1548 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1548 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1548 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1549 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T514 _ _ h1 h2 hn)
private theorem clause1549 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1549 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1549 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1549 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1550 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T693 _ _ h1 h2 hn)
private theorem clause1550 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule1550 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1550 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1550 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1551 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T691 _ _ h1 h2 hn)
private theorem clause1551 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (TopologyByExample.SemiregularSpace X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1551 X t h0 h1)))) Or.inl
private theorem satisfies1551 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1551 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1552 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : ¬(T2Space X)) :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T692 _ _ h1 hn h2)
private theorem clause1552 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ (T2Space X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1552 X t h0 h1)))) Or.inl
private theorem satisfies1552 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨254, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1552 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1553 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T704 _ _ hn h1 h2)
private theorem clause1553 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .sequence X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1553 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1553 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1553 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1554 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [SpectralSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T688 _ _ hn h1 inferInstance)
private theorem clause1554 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(SpectralSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1554 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1554 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1554 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1555 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [SpectralSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T687 _ _ h1 hn inferInstance)
private theorem clause1555 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(SpectralSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1555 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1555 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1555 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1556 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.manifold h1
private theorem clause1556 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ (TopologyByExample.LocalModels.Manifold true X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1556 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1556 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1556 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1557 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T849 _ _ hn h1 inferInstance)
private theorem clause1557 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1557 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1557 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1557 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1558 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T350 _ _ h1 hn inferInstance)
private theorem clause1558 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed true X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed true X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1558 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1558 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨166, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1558 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1559 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1
private theorem clause1559 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ (TopologyByExample.LocalModels.Variable false X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr (@rule1559 X t h0)) Or.inl
private theorem satisfies1559 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1559 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1560 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T863 _ _ hn h1 h2)
private theorem clause1560 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h1 ↦ Or.inr (@rule1560 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1560 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1560 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1561 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T538 _ _ hn h1 inferInstance)
private theorem clause1561 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.RealVectorTopologySpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RealVectorTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule1561 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1561 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1561 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1562 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T481 _ _ hn h1 inferInstance)
private theorem clause1562 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1562 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1562 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1562 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1563 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [SpectralSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T554 _ _ hn h1 inferInstance)
private theorem clause1563 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(SpectralSpace X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (SpectralSpace X)).elim (fun h1 ↦ Or.inr (@rule1563 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1563 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1563 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1564 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T163 _ _ hn h1 h2)
private theorem clause1564 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1564 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1564 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1564 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1565 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T788 _ _ h1 h2 hn)
private theorem clause1565 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1565 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1565 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1565 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1566 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold h1
private theorem clause1566 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(T2Space X) ∨ ¬(SecondCountableTopology X) ∨ (TopologyByExample.LocalModels.Manifold false X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1566 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1566 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1566 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1567 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T442 _ _ hn h1 inferInstance)
private theorem clause1567 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.CollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1567 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1567 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1567 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1568 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T446 _ _ hn h1 inferInstance)
private theorem clause1568 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1568 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1568 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1568 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1569 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    CompletelyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T865 _ _ hn h1 inferInstance)
private theorem clause1569 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1569 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1569 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1569 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1570 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T601 _ _ hn h1 inferInstance)
private theorem clause1570 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1570 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1570 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1570 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1571 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance)
private theorem clause1571 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1571 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1571 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1571 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1572 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T852 _ _ h1 hn inferInstance)
private theorem clause1572 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Fixed false X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Fixed false X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1572 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1572 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨167, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1572 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1573 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_charts h1
private theorem clause1573 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr (@rule1573 X t h0)) Or.inl
private theorem satisfies1573 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1573 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1574 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean h1
private theorem clause1574 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr (@rule1574 X t h0)) Or.inl
private theorem satisfies1574 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1574 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1575 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1
private theorem clause1575 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.LocalModels.Fixed false X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr (@rule1575 X t h0)) Or.inl
private theorem satisfies1575 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1575 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1576 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.TargetSpaceClosures.locallyOrderable_of_locallyOneEuclidean h1
private theorem clause1576 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr (@rule1576 X t h0)) Or.inl
private theorem satisfies1576 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1576 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1577 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.SatV3.not_hasIsolatedPoint_of_charts h1
private theorem clause1577 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.HasIsolatedPoint X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr (@rule1577 X t h0)) Or.inl
private theorem satisfies1577 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1577 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1578 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T605 _ _ h1 h2 hn)
private theorem clause1578 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h1 ↦ Or.inr (@rule1578 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1578 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1578 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1579 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T478 _ _ h1 inferInstance hn)
private theorem clause1579 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(SecondCountableTopology X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule1579 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1579 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1579 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1580 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T158 _ _ h1 hn inferInstance)
private theorem clause1580 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (R1Space X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1580 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1580 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1580 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1581 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T775 _ _ h1 hn inferInstance)
private theorem clause1581 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalModels.Charts X ℝ) ∨ ¬(TopologyByExample.WeakHausdorffSpace X) ∨ (TopologyByExample.SemiregularSpace X) :=
  (Classical.em (TopologyByExample.LocalModels.Charts X ℝ)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeakHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule1581 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1581 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨168, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1581 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1582 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff
private theorem clause1582 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyOrderableSpace X) ∨ (TopologyByExample.LocallyHausdorffSpace X) :=
  (Classical.em (TopologyByExample.LocallyOrderableSpace X)).elim (fun h0 ↦ Or.inr (@rule1582 X t h0)) Or.inl
private theorem satisfies1582 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1582 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1583 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_1 _ _ inferInstance inferInstance hn)
private theorem clause1583 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyOrderableSpace X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.LocallyOrderableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1583 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1583 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨169, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1583 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1584 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T599 _ _ hn inferInstance inferInstance)
private theorem clause1584 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyOrderableSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.KCSpace X) :=
  (Classical.em (TopologyByExample.LocallyOrderableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1584 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1584 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨169, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1584 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1585 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
private theorem clause1585 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyPathConnectedSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (LocallyPathConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1585 X t h0)) Or.inl
private theorem satisfies1585 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1585 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1586 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_local
private theorem clause1586 (X : Type u) [t : TopologicalSpace X] : ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
  (Classical.em (LocallyPathConnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule1586 X t h0)) Or.inl
private theorem satisfies1586 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1586 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1587 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable
private theorem clause1587 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1587 X t h0)) Or.inl
private theorem satisfies1587 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1587 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1588 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0
private theorem clause1588 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ (R0Space X) :=
  (Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1588 X t h0)) Or.inl
private theorem satisfies1588 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1588 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1589 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T844 _ _ inferInstance inferInstance hn)
private theorem clause1589 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1589 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1589 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨171, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1589 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1590 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [T0Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable
private theorem clause1590 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule1590 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1590 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1590 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1591 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable
private theorem clause1591 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1591 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1591 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨171, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1591 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1592 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
private theorem clause1592 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1592 X t h0)) Or.inl
private theorem satisfies1592 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨172, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1592 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1593 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected
private theorem clause1593 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.LocallyRelativelyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1593 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1593 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1593 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1594 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    TopologyByExample.LocalHomotopy.one_of_simple h1
private theorem clause1594 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LocalSimple (X))).elim (fun h0 ↦ Or.inr (@rule1594 X t h0)) Or.inl
private theorem satisfies1594 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1594 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1595 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_localSimple h1
private theorem clause1595 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) ∨ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
  (Classical.em (TopologyByExample.LocalHomotopy.LocalSimple (X))).elim (fun h0 ↦ Or.inr (@rule1595 X t h0)) Or.inl
private theorem satisfies1595 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨173, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1595 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1596 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
private theorem clause1596 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr (@rule1596 X t h0)) Or.inl
private theorem satisfies1596 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1596 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1597 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologyByExample.Develop.Moore X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T060 _ _ hn h1 inferInstance)
private theorem clause1597 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ ¬(TopologyByExample.Develop.Moore X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h1 ↦ Or.inr (@rule1597 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1597 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1597 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1598 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologyByExample.Develop.Moore X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T730 _ _ h1 inferInstance hn)
private theorem clause1598 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ ¬(TopologyByExample.Develop.Moore X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h1 ↦ Or.inr (@rule1598 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1598 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1598 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1599 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T618 _ _ hn h1 inferInstance)
private theorem clause1599 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1599 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1599 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1599 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1600 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T287 _ _ hn h1 inferInstance)
private theorem clause1600 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1600 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1600 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1600 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1601 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T602 _ _ h1 hn inferInstance)
private theorem clause1601 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.StronglyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .fin .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1601 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1601 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨174, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1601 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1602 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)
private theorem clause1602 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (TopologyByExample.CompactTests.Hemicompact X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr (@rule1602 X t h0)) Or.inl
private theorem satisfies1602 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1602 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1603 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause1603 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .current X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr (@rule1603 X t h0)) Or.inl
private theorem satisfies1603 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1603 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1604 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
private theorem clause1604 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ (TopologyByExample.CoverGames.Wins .compact .one .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr (@rule1604 X t h0)) Or.inl
private theorem satisfies1604 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1604 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1605 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T181 _ _ h1 inferInstance hn)
private theorem clause1605 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ ¬(RegularSpace X) ∨ (TopologyByExample.StronglyParacompactSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule1605 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1605 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1605 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1606 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T349 _ _ h1 inferInstance hn)
private theorem clause1606 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ ¬(T1Space X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule1606 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1606 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1606 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1607 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [TopologyByExample.WSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T567 _ _ hn h1 inferInstance)
private theorem clause1607 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .compact .one .current X) ∨ ¬(TopologyByExample.WSpace X) ∨ (TopologyByExample.CompactTests.KOmega false X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .compact .one .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WSpace X)).elim (fun h1 ↦ Or.inr (@rule1607 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1607 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨175, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1607 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1608 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1
private theorem clause1608 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .current X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .two X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .current X)).elim (fun h0 ↦ Or.inr (@rule1608 X t h0)) Or.inl
private theorem satisfies1608 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1608 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1609 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_markov h1
private theorem clause1609 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .current X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .current X)).elim (fun h0 ↦ Or.inr (@rule1609 X t h0)) Or.inl
private theorem satisfies1609 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1609 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1610 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
private theorem clause1610 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h0 ↦ Or.inr (@rule1610 X t h0)) Or.inl
private theorem satisfies1610 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1610 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1611 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
private theorem clause1611 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.CoverGames.Wins .point .one .history X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h0 ↦ Or.inr (@rule1611 X t h0)) Or.inl
private theorem satisfies1611 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1611 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1612 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T741 _ _ h1 inferInstance hn)
private theorem clause1612 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1612 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1612 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨177, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1612 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1613 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2
private theorem clause1613 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Countable X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h2 ↦ Or.inr (@rule1613 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1613 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1613 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1614 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    LindelofSpace X :=
    TopologyByExample.CoverGames.menger_lindelof h1
private theorem clause1614 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h0 ↦ Or.inr (@rule1614 X t h0)) Or.inl
private theorem satisfies1614 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1614 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1615 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [TopologyByExample.SubmetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T450 _ _ hn h1 inferInstance)
private theorem clause1615 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule1615 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1615 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨178, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1615 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1616 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T678 _ _ h1 inferInstance hn)
private theorem clause1616 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∨ ¬(TotallySeparatedSpace X) ∨ (TopologyByExample.VanDouwenDSpace (X)) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .point .fin .sequence X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallySeparatedSpace X)).elim (fun h1 ↦ Or.inr (@rule1616 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1616 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨178, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1616 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1617 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
private theorem clause1617 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MetacompactSpace X) ∨ ¬(CountablyCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CountablyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1617 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1617 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1617 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1618 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
private theorem clause1618 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MetacompactSpace X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1618 X t h0)) Or.inl
private theorem satisfies1618 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1618 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1619 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact
private theorem clause1619 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MetacompactSpace X) ∨ (TopologyByExample.MetaLindelofSpace X) :=
  (Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1619 X t h0)) Or.inl
private theorem satisfies1619 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1619 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1620 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_metacompact
private theorem clause1620 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MetacompactSpace X) ∨ (TopologyByExample.SubmetacompactSpace X) :=
  (Classical.em (TopologyByExample.MetacompactSpace X)).elim (fun h0 ↦ Or.inr (@rule1620 X t h0)) Or.inl
private theorem satisfies1620 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1620 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1621 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.metric
private theorem clause1621 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1621 X t h0)) Or.inl
private theorem satisfies1621 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1621 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1622 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
private theorem clause1622 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1622 X t h0)) Or.inl
private theorem satisfies1622 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1622 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1623 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact
private theorem clause1623 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1623 X t h0)) Or.inl
private theorem satisfies1623 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1623 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1624 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable
private theorem clause1624 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.LocallyMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1624 X t h0)) Or.inl
private theorem satisfies1624 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1624 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1625 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable
private theorem clause1625 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.MonotonicallyNormalSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1625 X t h0)) Or.inl
private theorem satisfies1625 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1625 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1626 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
private theorem clause1626 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (ParacompactSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1626 X t h0)) Or.inl
private theorem satisfies1626 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1626 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1627 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
    inferInstance
private theorem clause1627 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1627 X t h0)) Or.inl
private theorem satisfies1627 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1627 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1628 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance
private theorem clause1628 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologicalSpace.PseudoMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1628 X t h0)) Or.inl
private theorem satisfies1628 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1628 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1629 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
private theorem clause1629 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (RegularSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1629 X t h0)) Or.inl
private theorem satisfies1629 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1629 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1630 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
private theorem clause1630 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1630 X t h0)) Or.inl
private theorem satisfies1630 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1630 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1631 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace
private theorem clause1631 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1631 X t h0)) Or.inl
private theorem satisfies1631 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1631 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1632 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance
private theorem clause1632 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule1632 X t h0)) Or.inl
private theorem satisfies1632 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1632 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1633 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [SeqCompactSpace X] :
    CompactSpace X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; compactSpace_iff_seqCompactSpace.mpr inferInstance
private theorem clause1633 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(SeqCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1633 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1633 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1633 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1634 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T016 _ _ inferInstance hn h2)
private theorem clause1634 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .fin .history X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .fin .history X)).elim (fun h1 ↦ Or.inr (@rule1634 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1634 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1634 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1635 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T676 _ _ inferInstance hn h2)
private theorem clause1635 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1635 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1635 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1635 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1636 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn)
private theorem clause1636 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .history X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .history X)).elim (fun h1 ↦ Or.inr (@rule1636 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1636 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1636 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1637 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
private theorem clause1637 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(WeaklyLocallyCompactSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1637 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1637 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨181, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1637 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1638 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_monotoneNormal
private theorem clause1638 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MonotonicallyNormalSpace X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.MonotonicallyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1638 X t h0)) Or.inl
private theorem satisfies1638 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1638 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1639 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal
private theorem clause1639 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MonotonicallyNormalSpace X) ∨ (T1Space X) :=
  (Classical.em (TopologyByExample.MonotonicallyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1639 X t h0)) Or.inl
private theorem satisfies1639 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1639 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1640 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T804 _ _ hn inferInstance h2)
private theorem clause1640 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MonotonicallyNormalSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (TopologyByExample.MonotonicallyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1640 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1640 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨182, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1640 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1641 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T625 _ _ inferInstance h2 hn)
private theorem clause1641 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.MonotonicallyNormalSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.MonotonicallyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1641 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1641 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨182, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1641 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1642 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable
private theorem clause1642 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Moore X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h0 ↦ Or.inr (@rule1642 X t h0)) Or.inl
private theorem satisfies1642 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1642 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1643 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Develop.regular
private theorem clause1643 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Moore X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h0 ↦ Or.inr (@rule1643 X t h0)) Or.inl
private theorem satisfies1643 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1643 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1644 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T507 _ _ inferInstance h2 hn)
private theorem clause1644 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.Develop.Moore X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (TopologyByExample.Develop.Moore X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule1644 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1644 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨183, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1644 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1645 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous
private theorem clause1645 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim (h4 (@rule1645 X t h0 h1 h2 h3 h5))) id)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1645 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause1645 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1646 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_admitsTopologicalGroupStructure
private theorem clause1646 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim (h4 (@rule1646 X t h0 h1 h2 h3 h5))) id)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1646 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause1646 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1647 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_rigid_discrete
private theorem clause1647 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h4 ↦ Or.inr (@rule1647 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1647 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause1647 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1648 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [AlexandrovDiscrete X] [TopologyByExample.DSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_alexandrov_of_dSpace
private theorem clause1648 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(AlexandrovDiscrete X) ∨ ¬(TopologyByExample.DSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (AlexandrovDiscrete X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h2 ↦ Or.inr (@rule1648 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1648 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1648 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1649 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_noetherianSpace
private theorem clause1649 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1649 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1649 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1649 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1650 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_noetherian_of_cSpace
private theorem clause1650 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.CSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CSpace X)).elim (fun h2 ↦ Or.inr (@rule1650 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1650 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1650 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1651 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.NoetherianValues.stronglyConnected
private theorem clause1651 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(PreconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1651 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1651 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1651 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1652 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.HarvestedImplications.countable_of_noetherian_dSpace_firstCountable
private theorem clause1652 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ ¬(FirstCountableTopology X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1652 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1652 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1652 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1653 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5147.countable_of_noetherian_of_dSpace_of_firstCountable
private theorem clause1653 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ ¬(FirstCountableTopology X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1653 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1653 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1653 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1654 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    Countable X :=
    TopologyByExample.HasCountableDispersionSet.countable_of_noetherianSpace
private theorem clause1654 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.HasCountableDispersionSet X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasCountableDispersionSet X)).elim (fun h1 ↦ Or.inr (@rule1654 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1654 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1654 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1655 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian
private theorem clause1655 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1655 X t h0)) Or.inl
private theorem satisfies1655 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1655 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1656 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_noetherianSpace
private theorem clause1656 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1656 X t h0)) Or.inl
private theorem satisfies1656 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1656 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1657 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance
private theorem clause1657 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1657 X t h0)) Or.inl
private theorem satisfies1657 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1657 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1658 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
    inferInstance
private theorem clause1658 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1658 X t h0)) Or.inl
private theorem satisfies1658 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1658 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1659 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian
private theorem clause1659 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1659 X t h0)) Or.inl
private theorem satisfies1659 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1659 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1660 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace
private theorem clause1660 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1660 X t h0)) Or.inl
private theorem satisfies1660 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1660 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1661 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian
private theorem clause1661 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1661 X t h0)) Or.inl
private theorem satisfies1661 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1661 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1662 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.NoetherianValues.sequentiallyCompact
private theorem clause1662 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr (@rule1662 X t h0)) Or.inl
private theorem satisfies1662 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1662 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1663 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.KCSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_kcSpace
private theorem clause1663 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.KCSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.KCSpace X)).elim (fun h1 ↦ Or.inr (@rule1663 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1663 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1663 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1664 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.noetherian_quasiSober_separable
private theorem clause1664 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(QuasiSober X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (QuasiSober X)).elim (fun h1 ↦ Or.inr (@rule1664 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1664 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1664 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1665 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite_of_scattered
private theorem clause1665 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1665 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1665 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1665 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1666 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologicalSpace.NoetherianSpace X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_secondCountable_of_t0
private theorem clause1666 (X : Type u) [t : TopologicalSpace X] : ¬(T0Space X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(SecondCountableTopology X) ∨ (Countable X) :=
  (Classical.em (T0Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1666 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1666 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1666 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1667 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SemiregularSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace
private theorem clause1667 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.SemiregularSpace X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SemiregularSpace X)).elim (fun h1 ↦ Or.inr (@rule1667 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1667 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1667 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1668 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SoberSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_sober_of_firstCountable
private theorem clause1668 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.SoberSpace X) ∨ ¬(FirstCountableTopology X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SoberSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule1668 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1668 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1668 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1669 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.TDSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_sober_of_tdSpace
private theorem clause1669 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.SoberSpace X) ∨ ¬(TopologyByExample.TDSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SoberSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.TDSpace X)).elim (fun h2 ↦ Or.inr (@rule1669 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1669 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1669 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1670 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_tdSpace_of_dSpace_of_firstCountable
private theorem clause1670 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.TDSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ ¬(FirstCountableTopology X) ∨ (Countable X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.TDSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h3 ↦ Or.inr (@rule1670 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1670 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1670 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1671 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [T1Space X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpen_of_noetherian_unique
private theorem clause1671 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule1671 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1671 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1671 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1672 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite
private theorem clause1672 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.UniqueSequentialLimitsSpace X) ∨ (Finite X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniqueSequentialLimitsSpace X)).elim (fun h1 ↦ Or.inr (@rule1672 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1672 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1672 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1673 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
    TopologyByExample.noetherian_wellFiltered_quasiSober
private theorem clause1673 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(TopologyByExample.WellFilteredSpace X) ∨ (QuasiSober X) :=
  (Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WellFilteredSpace X)).elim (fun h1 ↦ Or.inr (@rule1673 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1673 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨184, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1673 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1674 (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton_iff_nontrivial.2 inferInstance
private theorem clause1674 (X : Type u) [t : TopologicalSpace X] : ¬(Nontrivial X) ∨ ¬(Subsingleton X) :=
  (Classical.em (Nontrivial X)).elim (fun h0 ↦ Or.inr (@rule1674 X t h0)) Or.inl
private theorem satisfies1674 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause1674 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1675 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_admitsTopologicalGroupStructure
private theorem clause1675 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1675 X t h0 h2))) id)))) Or.inl
private theorem satisfies1675 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1675 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1676 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible
private theorem clause1676 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1676 X t h0 h2))) id)))) Or.inl
private theorem satisfies1676 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1676 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1677 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
    inferInstance
private theorem clause1677 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.HasDispersionPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1677 X t h0 h2))) id)))) Or.inl
private theorem satisfies1677 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1677 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1678 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty
private theorem clause1678 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.FixedPointProperty X) ∨ ¬(Nonempty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FixedPointProperty X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1678 X t h0 h2))) id)))) Or.inl
private theorem satisfies1678 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1678 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1679 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint
private theorem clause1679 (X : Type u) [t : TopologicalSpace X] : ¬(Subsingleton X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (Subsingleton X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim (h1 (@rule1679 X t h0 h2))) id)))) Or.inl
private theorem satisfies1679 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1679 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1680 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace
private theorem clause1680 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EulerCharacteristicZeroSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim ((@rule1680 X t h0 h2) h1)) id)) Or.inl)) Or.inl
private theorem satisfies1680 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1680 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1681 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2
private theorem clause1681 (X : Type u) [t : TopologicalSpace X] : ¬(IsEmpty X ∨ SimplyConnectedSpace X) ∨ (IsEmpty X) ∨ (SimplyConnectedSpace X) :=
  (Classical.em (IsEmpty X ∨ SimplyConnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1681 X t h0 h1)))) Or.inl
private theorem satisfies1681 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1681 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1682 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.not_nowhere_of_weaklyLocallyCompact
private theorem clause1682 (X : Type u) [t : TopologicalSpace X] : ¬(WeaklyLocallyCompactSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (WeaklyLocallyCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h2 ↦ False.elim ((@rule1682 X t h0 h2) h1)) id)) Or.inl)) Or.inl
private theorem satisfies1682 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨297, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1682 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1683 (X : Type u) [TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) [PreirreducibleSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyMetacompact_of_nonmeagre h1
private theorem clause1683 (X : Type u) [t : TopologicalSpace X] : ¬(¬ IsMeagre (Set.univ : Set X)) ∨ ¬(PreirreducibleSpace X) ∨ ¬(TopologyByExample.CountablyMetacompactSpace X) ∨ (CountablyCompactSpace X) :=
  (Classical.em (¬ IsMeagre (Set.univ : Set X))).elim (fun h0 ↦ Or.inr ((Classical.em (PreirreducibleSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyMetacompactSpace X)).elim (fun h2 ↦ Or.inr (@rule1683 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1683 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1683 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1684 (X : Type u) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_normal_preconnected_locallyArcConnected
private theorem clause1684 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule1684 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1684 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause1684 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1685 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact
private theorem clause1685 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.CountablyMetacompactSpace X) ∨ (TopologyByExample.CountablyParacompactSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyMetacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1685 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1685 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1685 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1686 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.normal_fSpace_zeroSetF
private theorem clause1686 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.FSpace X) ∨ (TopologyByExample.ZeroSetFSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FSpace X)).elim (fun h1 ↦ Or.inr (@rule1686 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1686 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1686 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1687 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional
private theorem clause1687 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.FiniteDimensionalSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1687 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1687 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1687 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1688 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal
private theorem clause1688 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.GDeltaSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h1 ↦ Or.inr (@rule1688 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1688 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1688 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1689 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    NormalSpace X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toNormal h1
private theorem clause1689 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X ∧ T2Space X) ∨ (NormalSpace X) :=
  (Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule1689 X t h0)) Or.inl
private theorem satisfies1689 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1689 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1690 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1
private theorem clause1690 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X ∧ T2Space X) ∨ (T2Space X) :=
  (Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule1690 X t h0)) Or.inl
private theorem satisfies1690 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1690 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1691 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
    TopologyByExample.DowkerSpace.of_normal h1 h2
private theorem clause1691 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X ∧ T2Space X) ∨ (TopologyByExample.CountablyParacompactSpace X) ∨ (TopologyByExample.DowkerSpace (X)) :=
  (Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyParacompactSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1691 X t h0 h1)))) Or.inl
private theorem satisfies1691 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1691 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1692 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) [TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T318 _ _ h1 inferInstance hn)
private theorem clause1692 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1692 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1692 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨186, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1692 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1693 (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [TotallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
private theorem clause1693 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(T2Space X) ∨ ¬(SigmaCompactSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SigmaCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h3 ↦ Or.inr (@rule1693 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1693 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1693 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1694 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
private theorem clause1694 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ (TopologyByExample.PseudonormalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr (@rule1694 X t h0)) Or.inl
private theorem satisfies1694 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1694 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1695 (X : Type u) [TopologicalSpace X] [NormalSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_small h2
private theorem clause1695 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule1695 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1695 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1695 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1696 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_pSpace
private theorem clause1696 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.PSpace X) ∨ (TopologyByExample.DimAtMostOneSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule1696 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1696 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1696 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1697 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_normalSpace_of_paracompactSpace_of_scatteredSpace
private theorem clause1697 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(ParacompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h3 ↦ Or.inr (@rule1697 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1697 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1697 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1698 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
private theorem clause1698 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(ParacompactSpace X) ∨ (TopologyByExample.FullyT4Space X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1698 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1698 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1698 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1699 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.shrinking_of_normal_paracompact
private theorem clause1699 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(ParacompactSpace X) ∨ (TopologyByExample.ShrinkingSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1699 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1699 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1699 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1700 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace
private theorem clause1700 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.PseudocompactSpace X) ∨ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PseudocompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1700 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1700 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1700 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1701 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
private theorem clause1701 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(R0Space X) ∨ (CompletelyRegularSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule1701 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1701 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1701 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1702 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
private theorem clause1702 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.UltraconnectedSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1702 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1702 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1702 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1703 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected
private theorem clause1703 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1703 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1703 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1703 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1704 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong
private theorem clause1704 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(TopologyByExample.StronglyZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1704 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies1704 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1704 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1705 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.AbelianHomeomorphismGroup X)) [TopologyByExample.CountableSetsClosed X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T802 _ _ h1 inferInstance hn)
private theorem clause1705 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule1705 X t h0 h1)) Or.inl))
private theorem satisfies1705 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨2, of_decide_eq_true rfl⟩, true), (⟨67, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1705 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1706 (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) [NormalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T087 _ _ h1 inferInstance hn)
private theorem clause1706 (X : Type u) [t : TopologicalSpace X] : (4 ≤ Cardinal.mk X) ∨ ¬(NormalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (4 ≤ Cardinal.mk X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr (@rule1706 X t h0 h1)) Or.inl))
private theorem satisfies1706 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨18, of_decide_eq_true rfl⟩, true), (⟨187, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1706 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1707 (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T743 _ _ h1 hn inferInstance)
private theorem clause1707 (X : Type u) [t : TopologicalSpace X] : (4 ≤ Cardinal.mk X) ∨ ¬(ZeroDimensionalSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (4 ≤ Cardinal.mk X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule1707 X t h0 h1)) Or.inl))
private theorem satisfies1707 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨18, of_decide_eq_true rfl⟩, true), (⟨303, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1707 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1708 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T131 _ _ h1 hn h2)
private theorem clause1708 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) ∨ ¬(CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (TopologyByExample.BihomogeneousSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1708 X t h0 h1)) Or.inl))
private theorem satisfies1708 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨25, of_decide_eq_true rfl⟩, true), (⟨248, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1708 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1709 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T797 _ _ h1 hn h2)
private theorem clause1709 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) ∨ ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
  (Classical.em (TopologyByExample.BihomogeneousSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule1709 X t h0 h1)) Or.inl))
private theorem satisfies1709 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨25, of_decide_eq_true rfl⟩, true), (⟨249, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1709 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1710 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T659 _ _ h1 h2 hn)
private theorem clause1710 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.BihomogeneousSpace X) ∨ ¬(CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
  (Classical.em (TopologyByExample.BihomogeneousSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule1710 X t h0 h1)) Or.inl))
private theorem satisfies1710 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨25, of_decide_eq_true rfl⟩, true), (⟨249, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1710 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1711 (X : Type u) [TopologicalSpace X] (h1 : ¬(Cardinal.mk X = Cardinal.continuum)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T002 _ _ h1 hn h2)
private theorem clause1711 (X : Type u) [t : TopologicalSpace X] : (Cardinal.mk X = Cardinal.continuum) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.StronglyLocallyHomogeneousSpace X) :=
  (Classical.em (Cardinal.mk X = Cardinal.continuum)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1711 X t h0 h1)) Or.inl))
private theorem satisfies1711 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨31, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1711 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1712 (X : Type u) [TopologicalSpace X] (h1 : ¬(CompletelyRegularSpace X)) [TopologyByExample.UltraparacompactSpace X] :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T483 _ _ h1 hn inferInstance)
private theorem clause1712 (X : Type u) [t : TopologicalSpace X] : (CompletelyRegularSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1712 X t h0 h1)) Or.inl))
private theorem satisfies1712 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, true), (⟨285, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1712 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1713 (X : Type u) [TopologicalSpace X] (h1 : ¬(PreconnectedSpace X)) [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T390 _ _ h1 hn inferInstance)
private theorem clause1713 (X : Type u) [t : TopologicalSpace X] : (PreconnectedSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (PreconnectedSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1713 X t h0 h1)) Or.inl))
private theorem satisfies1713 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, true), (⟨288, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1713 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1714 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T096 _ _ h1 h2 hn)
private theorem clause1714 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.DSpace X) ∨ (¬ TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.DSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1714 X t h0 h1))))
private theorem satisfies1714 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨78, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1714 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1715 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T228 _ _ h1 h2 hn)
private theorem clause1715 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.DSpace X) ∨ (¬ TopologyByExample.HasDispersionPoint X) ∨ (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :=
  (Classical.em (TopologyByExample.DSpace X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1715 X t h0 h1))))
private theorem satisfies1715 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨78, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true), (⟨191, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1715 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1716 (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T753 _ _ h1 h2 hn)
private theorem clause1716 (X : Type u) [t : TopologicalSpace X] : (¬ TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1716 X t h0 h1)) Or.inl))
private theorem satisfies1716 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨84, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1716 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1717 (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T658 _ _ hn h1 h2)
private theorem clause1717 (X : Type u) [t : TopologicalSpace X] : (¬ TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule1717 X t h0 h1)) Or.inl))
private theorem satisfies1717 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨84, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause1717 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1718 (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T842 _ _ h1 hn h2)
private theorem clause1718 (X : Type u) [t : TopologicalSpace X] : (¬ TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.LocalModels.Manifold true X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold true X)).elim (fun h1 ↦ Or.inr (@rule1718 X t h0 h1)) Or.inl))
private theorem satisfies1718 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨84, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1718 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1719 (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T511 _ _ h1 hn h2)
private theorem clause1719 (X : Type u) [t : TopologicalSpace X] : (¬ TopologyByExample.HasDispersionPoint X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (¬ TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule1719 X t h0 h1)) Or.inl))
private theorem satisfies1719 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨84, of_decide_eq_true rfl⟩, true), (⟨293, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1719 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1720 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.AdmitsHSpaceStructure X)) [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T226 _ _ h1 inferInstance hn)
private theorem clause1720 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.AdmitsHSpaceStructure X) ∨ ¬(TopologyByExample.HereditarilyConnectedSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .history X) :=
  (Classical.em (TopologyByExample.AdmitsHSpaceStructure X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule1720 X t h0 h1)) Or.inl))
private theorem satisfies1720 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨116, of_decide_eq_true rfl⟩, true), (⟨128, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1720 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1721 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T696 _ _ h1 hn h2)
private theorem clause1721 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasClosedPoint X) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.HasClosedPoint X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule1721 X t h0 h1)) Or.inl))
private theorem satisfies1721 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨117, of_decide_eq_true rfl⟩, true), (⟨290, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1721 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1722 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasDispersionPoint X)) :
    ¬ TopologyByExample.HasDispersionPoint X :=
    ‹¬ TopologyByExample.HasDispersionPoint X›
private theorem clause1722 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasDispersionPoint X) ∨ (¬ TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (TopologyByExample.HasDispersionPoint X)).elim Or.inl (fun h0 ↦ Or.inr (@rule1722 X t h0))
private theorem satisfies1722 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1722 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1723 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1
private theorem clause1723 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.Alpha.Space .one X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr (@rule1723 X t h0))
private theorem satisfies1723 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1723 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1724 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T613 _ _ h1 hn inferInstance)
private theorem clause1724 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1724 X t h0 h1)) Or.inl))
private theorem satisfies1724 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨234, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1724 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1725 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T144 _ _ h1 hn inferInstance)
private theorem clause1725 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.HasNontrivialConvergentSequence X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule1725 X t h0 h1)) Or.inl))
private theorem satisfies1725 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨125, of_decide_eq_true rfl⟩, true), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1725 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1726 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
private theorem clause1726 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasNontrivialConvergentSequence X)).elim Or.inl (fun h1 ↦ Or.inr (@rule1726 X t h0 h1)))) Or.inl
private theorem satisfies1726 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1726 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1727 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(LocallyCompactSpace X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.not_locallyCompact_embeddableInRealLine_cdh_polish_linearlyOrderable h4
private theorem clause1727 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (LocallyCompactSpace X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr (@rule1727 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies1727 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause1727 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1728 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) [TopologyByExample.UniquelyHomogeneousSpace X] :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T324 _ _ h1 hn inferInstance)
private theorem clause1728 (X : Type u) [t : TopologicalSpace X] : (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim Or.inl (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule1728 X t h0 h1)) Or.inl))
private theorem satisfies1728 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨192, of_decide_eq_true rfl⟩, true), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause1728 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule1729 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
private theorem clause1729 (X : Type u) [t : TopologicalSpace X] : (TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim Or.inl (fun h0 ↦ Or.inr (@rule1729 X t h0))
private theorem satisfies1729 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause1729 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1384 ≤ i.val) (hhi : i.val < 1512) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1448 then if h1 : i.val < 1416 then if h2 : i.val < 1400 then if h3 : i.val < 1392 then if h4 : i.val < 1388 then if h5 : i.val < 1386 then if h6 : i.val < 1385 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1384, of_decide_eq_true rfl⟩).symm (satisfies1384 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1385, of_decide_eq_true rfl⟩).symm (satisfies1385 X) else if h6 : i.val < 1387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1386, of_decide_eq_true rfl⟩).symm (satisfies1386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1387, of_decide_eq_true rfl⟩).symm (satisfies1387 X) else if h5 : i.val < 1390 then if h6 : i.val < 1389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1388, of_decide_eq_true rfl⟩).symm (satisfies1388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1389, of_decide_eq_true rfl⟩).symm (satisfies1389 X) else if h6 : i.val < 1391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1390, of_decide_eq_true rfl⟩).symm (satisfies1390 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1391, of_decide_eq_true rfl⟩).symm (satisfies1391 X) else if h4 : i.val < 1396 then if h5 : i.val < 1394 then if h6 : i.val < 1393 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1392, of_decide_eq_true rfl⟩).symm (satisfies1392 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1393, of_decide_eq_true rfl⟩).symm (satisfies1393 X) else if h6 : i.val < 1395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1394, of_decide_eq_true rfl⟩).symm (satisfies1394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1395, of_decide_eq_true rfl⟩).symm (satisfies1395 X) else if h5 : i.val < 1398 then if h6 : i.val < 1397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1396, of_decide_eq_true rfl⟩).symm (satisfies1396 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1397, of_decide_eq_true rfl⟩).symm (satisfies1397 X) else if h6 : i.val < 1399 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1398, of_decide_eq_true rfl⟩).symm (satisfies1398 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1399, of_decide_eq_true rfl⟩).symm (satisfies1399 X) else if h3 : i.val < 1408 then if h4 : i.val < 1404 then if h5 : i.val < 1402 then if h6 : i.val < 1401 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1400, of_decide_eq_true rfl⟩).symm (satisfies1400 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1401, of_decide_eq_true rfl⟩).symm (satisfies1401 X) else if h6 : i.val < 1403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1402, of_decide_eq_true rfl⟩).symm (satisfies1402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1403, of_decide_eq_true rfl⟩).symm (satisfies1403 X) else if h5 : i.val < 1406 then if h6 : i.val < 1405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1404, of_decide_eq_true rfl⟩).symm (satisfies1404 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1405, of_decide_eq_true rfl⟩).symm (satisfies1405 X) else if h6 : i.val < 1407 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1406, of_decide_eq_true rfl⟩).symm (satisfies1406 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1407, of_decide_eq_true rfl⟩).symm (satisfies1407 X) else if h4 : i.val < 1412 then if h5 : i.val < 1410 then if h6 : i.val < 1409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1408, of_decide_eq_true rfl⟩).symm (satisfies1408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1409, of_decide_eq_true rfl⟩).symm (satisfies1409 X) else if h6 : i.val < 1411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1410, of_decide_eq_true rfl⟩).symm (satisfies1410 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1411, of_decide_eq_true rfl⟩).symm (satisfies1411 X) else if h5 : i.val < 1414 then if h6 : i.val < 1413 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1412, of_decide_eq_true rfl⟩).symm (satisfies1412 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1413, of_decide_eq_true rfl⟩).symm (satisfies1413 X) else if h6 : i.val < 1415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1414, of_decide_eq_true rfl⟩).symm (satisfies1414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1415, of_decide_eq_true rfl⟩).symm (satisfies1415 X) else if h2 : i.val < 1432 then if h3 : i.val < 1424 then if h4 : i.val < 1420 then if h5 : i.val < 1418 then if h6 : i.val < 1417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1416, of_decide_eq_true rfl⟩).symm (satisfies1416 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1417, of_decide_eq_true rfl⟩).symm (satisfies1417 X) else if h6 : i.val < 1419 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1418, of_decide_eq_true rfl⟩).symm (satisfies1418 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1419, of_decide_eq_true rfl⟩).symm (satisfies1419 X) else if h5 : i.val < 1422 then if h6 : i.val < 1421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1420, of_decide_eq_true rfl⟩).symm (satisfies1420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1421, of_decide_eq_true rfl⟩).symm (satisfies1421 X) else if h6 : i.val < 1423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1422, of_decide_eq_true rfl⟩).symm (satisfies1422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1423, of_decide_eq_true rfl⟩).symm (satisfies1423 X) else if h4 : i.val < 1428 then if h5 : i.val < 1426 then if h6 : i.val < 1425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1424, of_decide_eq_true rfl⟩).symm (satisfies1424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1425, of_decide_eq_true rfl⟩).symm (satisfies1425 X) else if h6 : i.val < 1427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1426, of_decide_eq_true rfl⟩).symm (satisfies1426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1427, of_decide_eq_true rfl⟩).symm (satisfies1427 X) else if h5 : i.val < 1430 then if h6 : i.val < 1429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1428, of_decide_eq_true rfl⟩).symm (satisfies1428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1429, of_decide_eq_true rfl⟩).symm (satisfies1429 X) else if h6 : i.val < 1431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1430, of_decide_eq_true rfl⟩).symm (satisfies1430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1431, of_decide_eq_true rfl⟩).symm (satisfies1431 X) else if h3 : i.val < 1440 then if h4 : i.val < 1436 then if h5 : i.val < 1434 then if h6 : i.val < 1433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1432, of_decide_eq_true rfl⟩).symm (satisfies1432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1433, of_decide_eq_true rfl⟩).symm (satisfies1433 X) else if h6 : i.val < 1435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1434, of_decide_eq_true rfl⟩).symm (satisfies1434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1435, of_decide_eq_true rfl⟩).symm (satisfies1435 X) else if h5 : i.val < 1438 then if h6 : i.val < 1437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1436, of_decide_eq_true rfl⟩).symm (satisfies1436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1437, of_decide_eq_true rfl⟩).symm (satisfies1437 X) else if h6 : i.val < 1439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1438, of_decide_eq_true rfl⟩).symm (satisfies1438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1439, of_decide_eq_true rfl⟩).symm (satisfies1439 X) else if h4 : i.val < 1444 then if h5 : i.val < 1442 then if h6 : i.val < 1441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1440, of_decide_eq_true rfl⟩).symm (satisfies1440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1441, of_decide_eq_true rfl⟩).symm (satisfies1441 X) else if h6 : i.val < 1443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1442, of_decide_eq_true rfl⟩).symm (satisfies1442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1443, of_decide_eq_true rfl⟩).symm (satisfies1443 X) else if h5 : i.val < 1446 then if h6 : i.val < 1445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1444, of_decide_eq_true rfl⟩).symm (satisfies1444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1445, of_decide_eq_true rfl⟩).symm (satisfies1445 X) else if h6 : i.val < 1447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1446, of_decide_eq_true rfl⟩).symm (satisfies1446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1447, of_decide_eq_true rfl⟩).symm (satisfies1447 X) else if h1 : i.val < 1480 then if h2 : i.val < 1464 then if h3 : i.val < 1456 then if h4 : i.val < 1452 then if h5 : i.val < 1450 then if h6 : i.val < 1449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1448, of_decide_eq_true rfl⟩).symm (satisfies1448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1449, of_decide_eq_true rfl⟩).symm (satisfies1449 X) else if h6 : i.val < 1451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1450, of_decide_eq_true rfl⟩).symm (satisfies1450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1451, of_decide_eq_true rfl⟩).symm (satisfies1451 X) else if h5 : i.val < 1454 then if h6 : i.val < 1453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1452, of_decide_eq_true rfl⟩).symm (satisfies1452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1453, of_decide_eq_true rfl⟩).symm (satisfies1453 X) else if h6 : i.val < 1455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1454, of_decide_eq_true rfl⟩).symm (satisfies1454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1455, of_decide_eq_true rfl⟩).symm (satisfies1455 X) else if h4 : i.val < 1460 then if h5 : i.val < 1458 then if h6 : i.val < 1457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1456, of_decide_eq_true rfl⟩).symm (satisfies1456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1457, of_decide_eq_true rfl⟩).symm (satisfies1457 X) else if h6 : i.val < 1459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1458, of_decide_eq_true rfl⟩).symm (satisfies1458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1459, of_decide_eq_true rfl⟩).symm (satisfies1459 X) else if h5 : i.val < 1462 then if h6 : i.val < 1461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1460, of_decide_eq_true rfl⟩).symm (satisfies1460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1461, of_decide_eq_true rfl⟩).symm (satisfies1461 X) else if h6 : i.val < 1463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1462, of_decide_eq_true rfl⟩).symm (satisfies1462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1463, of_decide_eq_true rfl⟩).symm (satisfies1463 X) else if h3 : i.val < 1472 then if h4 : i.val < 1468 then if h5 : i.val < 1466 then if h6 : i.val < 1465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1464, of_decide_eq_true rfl⟩).symm (satisfies1464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1465, of_decide_eq_true rfl⟩).symm (satisfies1465 X) else if h6 : i.val < 1467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1466, of_decide_eq_true rfl⟩).symm (satisfies1466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1467, of_decide_eq_true rfl⟩).symm (satisfies1467 X) else if h5 : i.val < 1470 then if h6 : i.val < 1469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1468, of_decide_eq_true rfl⟩).symm (satisfies1468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1469, of_decide_eq_true rfl⟩).symm (satisfies1469 X) else if h6 : i.val < 1471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1470, of_decide_eq_true rfl⟩).symm (satisfies1470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1471, of_decide_eq_true rfl⟩).symm (satisfies1471 X) else if h4 : i.val < 1476 then if h5 : i.val < 1474 then if h6 : i.val < 1473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1472, of_decide_eq_true rfl⟩).symm (satisfies1472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1473, of_decide_eq_true rfl⟩).symm (satisfies1473 X) else if h6 : i.val < 1475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1474, of_decide_eq_true rfl⟩).symm (satisfies1474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1475, of_decide_eq_true rfl⟩).symm (satisfies1475 X) else if h5 : i.val < 1478 then if h6 : i.val < 1477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1476, of_decide_eq_true rfl⟩).symm (satisfies1476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1477, of_decide_eq_true rfl⟩).symm (satisfies1477 X) else if h6 : i.val < 1479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1478, of_decide_eq_true rfl⟩).symm (satisfies1478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1479, of_decide_eq_true rfl⟩).symm (satisfies1479 X) else if h2 : i.val < 1496 then if h3 : i.val < 1488 then if h4 : i.val < 1484 then if h5 : i.val < 1482 then if h6 : i.val < 1481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1480, of_decide_eq_true rfl⟩).symm (satisfies1480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1481, of_decide_eq_true rfl⟩).symm (satisfies1481 X) else if h6 : i.val < 1483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1482, of_decide_eq_true rfl⟩).symm (satisfies1482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1483, of_decide_eq_true rfl⟩).symm (satisfies1483 X) else if h5 : i.val < 1486 then if h6 : i.val < 1485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1484, of_decide_eq_true rfl⟩).symm (satisfies1484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1485, of_decide_eq_true rfl⟩).symm (satisfies1485 X) else if h6 : i.val < 1487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1486, of_decide_eq_true rfl⟩).symm (satisfies1486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1487, of_decide_eq_true rfl⟩).symm (satisfies1487 X) else if h4 : i.val < 1492 then if h5 : i.val < 1490 then if h6 : i.val < 1489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1488, of_decide_eq_true rfl⟩).symm (satisfies1488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1489, of_decide_eq_true rfl⟩).symm (satisfies1489 X) else if h6 : i.val < 1491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1490, of_decide_eq_true rfl⟩).symm (satisfies1490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1491, of_decide_eq_true rfl⟩).symm (satisfies1491 X) else if h5 : i.val < 1494 then if h6 : i.val < 1493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1492, of_decide_eq_true rfl⟩).symm (satisfies1492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1493, of_decide_eq_true rfl⟩).symm (satisfies1493 X) else if h6 : i.val < 1495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1494, of_decide_eq_true rfl⟩).symm (satisfies1494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1495, of_decide_eq_true rfl⟩).symm (satisfies1495 X) else if h3 : i.val < 1504 then if h4 : i.val < 1500 then if h5 : i.val < 1498 then if h6 : i.val < 1497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1496, of_decide_eq_true rfl⟩).symm (satisfies1496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1497, of_decide_eq_true rfl⟩).symm (satisfies1497 X) else if h6 : i.val < 1499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1498, of_decide_eq_true rfl⟩).symm (satisfies1498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1499, of_decide_eq_true rfl⟩).symm (satisfies1499 X) else if h5 : i.val < 1502 then if h6 : i.val < 1501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1500, of_decide_eq_true rfl⟩).symm (satisfies1500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1501, of_decide_eq_true rfl⟩).symm (satisfies1501 X) else if h6 : i.val < 1503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1502, of_decide_eq_true rfl⟩).symm (satisfies1502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1503, of_decide_eq_true rfl⟩).symm (satisfies1503 X) else if h4 : i.val < 1508 then if h5 : i.val < 1506 then if h6 : i.val < 1505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1504, of_decide_eq_true rfl⟩).symm (satisfies1504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1505, of_decide_eq_true rfl⟩).symm (satisfies1505 X) else if h6 : i.val < 1507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1506, of_decide_eq_true rfl⟩).symm (satisfies1506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1507, of_decide_eq_true rfl⟩).symm (satisfies1507 X) else if h5 : i.val < 1510 then if h6 : i.val < 1509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1508, of_decide_eq_true rfl⟩).symm (satisfies1508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1509, of_decide_eq_true rfl⟩).symm (satisfies1509 X) else if h6 : i.val < 1511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1510, of_decide_eq_true rfl⟩).symm (satisfies1510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1511, of_decide_eq_true rfl⟩).symm (satisfies1511 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1512 ≤ i.val) (hhi : i.val < 1640) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1576 then if h1 : i.val < 1544 then if h2 : i.val < 1528 then if h3 : i.val < 1520 then if h4 : i.val < 1516 then if h5 : i.val < 1514 then if h6 : i.val < 1513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨1512, of_decide_eq_true rfl⟩).symm (satisfies1512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1513, of_decide_eq_true rfl⟩).symm (satisfies1513 X) else if h6 : i.val < 1515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1514, of_decide_eq_true rfl⟩).symm (satisfies1514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1515, of_decide_eq_true rfl⟩).symm (satisfies1515 X) else if h5 : i.val < 1518 then if h6 : i.val < 1517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1516, of_decide_eq_true rfl⟩).symm (satisfies1516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1517, of_decide_eq_true rfl⟩).symm (satisfies1517 X) else if h6 : i.val < 1519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1518, of_decide_eq_true rfl⟩).symm (satisfies1518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1519, of_decide_eq_true rfl⟩).symm (satisfies1519 X) else if h4 : i.val < 1524 then if h5 : i.val < 1522 then if h6 : i.val < 1521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1520, of_decide_eq_true rfl⟩).symm (satisfies1520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1521, of_decide_eq_true rfl⟩).symm (satisfies1521 X) else if h6 : i.val < 1523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1522, of_decide_eq_true rfl⟩).symm (satisfies1522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1523, of_decide_eq_true rfl⟩).symm (satisfies1523 X) else if h5 : i.val < 1526 then if h6 : i.val < 1525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1524, of_decide_eq_true rfl⟩).symm (satisfies1524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1525, of_decide_eq_true rfl⟩).symm (satisfies1525 X) else if h6 : i.val < 1527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1526, of_decide_eq_true rfl⟩).symm (satisfies1526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1527, of_decide_eq_true rfl⟩).symm (satisfies1527 X) else if h3 : i.val < 1536 then if h4 : i.val < 1532 then if h5 : i.val < 1530 then if h6 : i.val < 1529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1528, of_decide_eq_true rfl⟩).symm (satisfies1528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1529, of_decide_eq_true rfl⟩).symm (satisfies1529 X) else if h6 : i.val < 1531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1530, of_decide_eq_true rfl⟩).symm (satisfies1530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1531, of_decide_eq_true rfl⟩).symm (satisfies1531 X) else if h5 : i.val < 1534 then if h6 : i.val < 1533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1532, of_decide_eq_true rfl⟩).symm (satisfies1532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1533, of_decide_eq_true rfl⟩).symm (satisfies1533 X) else if h6 : i.val < 1535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1534, of_decide_eq_true rfl⟩).symm (satisfies1534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1535, of_decide_eq_true rfl⟩).symm (satisfies1535 X) else if h4 : i.val < 1540 then if h5 : i.val < 1538 then if h6 : i.val < 1537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1536, of_decide_eq_true rfl⟩).symm (satisfies1536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1537, of_decide_eq_true rfl⟩).symm (satisfies1537 X) else if h6 : i.val < 1539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1538, of_decide_eq_true rfl⟩).symm (satisfies1538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1539, of_decide_eq_true rfl⟩).symm (satisfies1539 X) else if h5 : i.val < 1542 then if h6 : i.val < 1541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1540, of_decide_eq_true rfl⟩).symm (satisfies1540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1541, of_decide_eq_true rfl⟩).symm (satisfies1541 X) else if h6 : i.val < 1543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1542, of_decide_eq_true rfl⟩).symm (satisfies1542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1543, of_decide_eq_true rfl⟩).symm (satisfies1543 X) else if h2 : i.val < 1560 then if h3 : i.val < 1552 then if h4 : i.val < 1548 then if h5 : i.val < 1546 then if h6 : i.val < 1545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1544, of_decide_eq_true rfl⟩).symm (satisfies1544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1545, of_decide_eq_true rfl⟩).symm (satisfies1545 X) else if h6 : i.val < 1547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1546, of_decide_eq_true rfl⟩).symm (satisfies1546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1547, of_decide_eq_true rfl⟩).symm (satisfies1547 X) else if h5 : i.val < 1550 then if h6 : i.val < 1549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1548, of_decide_eq_true rfl⟩).symm (satisfies1548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1549, of_decide_eq_true rfl⟩).symm (satisfies1549 X) else if h6 : i.val < 1551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1550, of_decide_eq_true rfl⟩).symm (satisfies1550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1551, of_decide_eq_true rfl⟩).symm (satisfies1551 X) else if h4 : i.val < 1556 then if h5 : i.val < 1554 then if h6 : i.val < 1553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1552, of_decide_eq_true rfl⟩).symm (satisfies1552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1553, of_decide_eq_true rfl⟩).symm (satisfies1553 X) else if h6 : i.val < 1555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1554, of_decide_eq_true rfl⟩).symm (satisfies1554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1555, of_decide_eq_true rfl⟩).symm (satisfies1555 X) else if h5 : i.val < 1558 then if h6 : i.val < 1557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1556, of_decide_eq_true rfl⟩).symm (satisfies1556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1557, of_decide_eq_true rfl⟩).symm (satisfies1557 X) else if h6 : i.val < 1559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1558, of_decide_eq_true rfl⟩).symm (satisfies1558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1559, of_decide_eq_true rfl⟩).symm (satisfies1559 X) else if h3 : i.val < 1568 then if h4 : i.val < 1564 then if h5 : i.val < 1562 then if h6 : i.val < 1561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1560, of_decide_eq_true rfl⟩).symm (satisfies1560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1561, of_decide_eq_true rfl⟩).symm (satisfies1561 X) else if h6 : i.val < 1563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1562, of_decide_eq_true rfl⟩).symm (satisfies1562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1563, of_decide_eq_true rfl⟩).symm (satisfies1563 X) else if h5 : i.val < 1566 then if h6 : i.val < 1565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1564, of_decide_eq_true rfl⟩).symm (satisfies1564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1565, of_decide_eq_true rfl⟩).symm (satisfies1565 X) else if h6 : i.val < 1567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1566, of_decide_eq_true rfl⟩).symm (satisfies1566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1567, of_decide_eq_true rfl⟩).symm (satisfies1567 X) else if h4 : i.val < 1572 then if h5 : i.val < 1570 then if h6 : i.val < 1569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1568, of_decide_eq_true rfl⟩).symm (satisfies1568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1569, of_decide_eq_true rfl⟩).symm (satisfies1569 X) else if h6 : i.val < 1571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1570, of_decide_eq_true rfl⟩).symm (satisfies1570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1571, of_decide_eq_true rfl⟩).symm (satisfies1571 X) else if h5 : i.val < 1574 then if h6 : i.val < 1573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1572, of_decide_eq_true rfl⟩).symm (satisfies1572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1573, of_decide_eq_true rfl⟩).symm (satisfies1573 X) else if h6 : i.val < 1575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1574, of_decide_eq_true rfl⟩).symm (satisfies1574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1575, of_decide_eq_true rfl⟩).symm (satisfies1575 X) else if h1 : i.val < 1608 then if h2 : i.val < 1592 then if h3 : i.val < 1584 then if h4 : i.val < 1580 then if h5 : i.val < 1578 then if h6 : i.val < 1577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨1576, of_decide_eq_true rfl⟩).symm (satisfies1576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1577, of_decide_eq_true rfl⟩).symm (satisfies1577 X) else if h6 : i.val < 1579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1578, of_decide_eq_true rfl⟩).symm (satisfies1578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1579, of_decide_eq_true rfl⟩).symm (satisfies1579 X) else if h5 : i.val < 1582 then if h6 : i.val < 1581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1580, of_decide_eq_true rfl⟩).symm (satisfies1580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1581, of_decide_eq_true rfl⟩).symm (satisfies1581 X) else if h6 : i.val < 1583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1582, of_decide_eq_true rfl⟩).symm (satisfies1582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1583, of_decide_eq_true rfl⟩).symm (satisfies1583 X) else if h4 : i.val < 1588 then if h5 : i.val < 1586 then if h6 : i.val < 1585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1584, of_decide_eq_true rfl⟩).symm (satisfies1584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1585, of_decide_eq_true rfl⟩).symm (satisfies1585 X) else if h6 : i.val < 1587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1586, of_decide_eq_true rfl⟩).symm (satisfies1586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1587, of_decide_eq_true rfl⟩).symm (satisfies1587 X) else if h5 : i.val < 1590 then if h6 : i.val < 1589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1588, of_decide_eq_true rfl⟩).symm (satisfies1588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1589, of_decide_eq_true rfl⟩).symm (satisfies1589 X) else if h6 : i.val < 1591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1590, of_decide_eq_true rfl⟩).symm (satisfies1590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1591, of_decide_eq_true rfl⟩).symm (satisfies1591 X) else if h3 : i.val < 1600 then if h4 : i.val < 1596 then if h5 : i.val < 1594 then if h6 : i.val < 1593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1592, of_decide_eq_true rfl⟩).symm (satisfies1592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1593, of_decide_eq_true rfl⟩).symm (satisfies1593 X) else if h6 : i.val < 1595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1594, of_decide_eq_true rfl⟩).symm (satisfies1594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1595, of_decide_eq_true rfl⟩).symm (satisfies1595 X) else if h5 : i.val < 1598 then if h6 : i.val < 1597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1596, of_decide_eq_true rfl⟩).symm (satisfies1596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1597, of_decide_eq_true rfl⟩).symm (satisfies1597 X) else if h6 : i.val < 1599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1598, of_decide_eq_true rfl⟩).symm (satisfies1598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1599, of_decide_eq_true rfl⟩).symm (satisfies1599 X) else if h4 : i.val < 1604 then if h5 : i.val < 1602 then if h6 : i.val < 1601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1600, of_decide_eq_true rfl⟩).symm (satisfies1600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1601, of_decide_eq_true rfl⟩).symm (satisfies1601 X) else if h6 : i.val < 1603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1602, of_decide_eq_true rfl⟩).symm (satisfies1602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1603, of_decide_eq_true rfl⟩).symm (satisfies1603 X) else if h5 : i.val < 1606 then if h6 : i.val < 1605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1604, of_decide_eq_true rfl⟩).symm (satisfies1604 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1605, of_decide_eq_true rfl⟩).symm (satisfies1605 X) else if h6 : i.val < 1607 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1606, of_decide_eq_true rfl⟩).symm (satisfies1606 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1607, of_decide_eq_true rfl⟩).symm (satisfies1607 X) else if h2 : i.val < 1624 then if h3 : i.val < 1616 then if h4 : i.val < 1612 then if h5 : i.val < 1610 then if h6 : i.val < 1609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨1608, of_decide_eq_true rfl⟩).symm (satisfies1608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1609, of_decide_eq_true rfl⟩).symm (satisfies1609 X) else if h6 : i.val < 1611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1610, of_decide_eq_true rfl⟩).symm (satisfies1610 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1611, of_decide_eq_true rfl⟩).symm (satisfies1611 X) else if h5 : i.val < 1614 then if h6 : i.val < 1613 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1612, of_decide_eq_true rfl⟩).symm (satisfies1612 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1613, of_decide_eq_true rfl⟩).symm (satisfies1613 X) else if h6 : i.val < 1615 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1614, of_decide_eq_true rfl⟩).symm (satisfies1614 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1615, of_decide_eq_true rfl⟩).symm (satisfies1615 X) else if h4 : i.val < 1620 then if h5 : i.val < 1618 then if h6 : i.val < 1617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1616, of_decide_eq_true rfl⟩).symm (satisfies1616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1617, of_decide_eq_true rfl⟩).symm (satisfies1617 X) else if h6 : i.val < 1619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1618, of_decide_eq_true rfl⟩).symm (satisfies1618 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1619, of_decide_eq_true rfl⟩).symm (satisfies1619 X) else if h5 : i.val < 1622 then if h6 : i.val < 1621 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1620, of_decide_eq_true rfl⟩).symm (satisfies1620 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1621, of_decide_eq_true rfl⟩).symm (satisfies1621 X) else if h6 : i.val < 1623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1622, of_decide_eq_true rfl⟩).symm (satisfies1622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1623, of_decide_eq_true rfl⟩).symm (satisfies1623 X) else if h3 : i.val < 1632 then if h4 : i.val < 1628 then if h5 : i.val < 1626 then if h6 : i.val < 1625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨1624, of_decide_eq_true rfl⟩).symm (satisfies1624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1625, of_decide_eq_true rfl⟩).symm (satisfies1625 X) else if h6 : i.val < 1627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1626, of_decide_eq_true rfl⟩).symm (satisfies1626 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1627, of_decide_eq_true rfl⟩).symm (satisfies1627 X) else if h5 : i.val < 1630 then if h6 : i.val < 1629 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1628, of_decide_eq_true rfl⟩).symm (satisfies1628 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1629, of_decide_eq_true rfl⟩).symm (satisfies1629 X) else if h6 : i.val < 1631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1630, of_decide_eq_true rfl⟩).symm (satisfies1630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1631, of_decide_eq_true rfl⟩).symm (satisfies1631 X) else if h4 : i.val < 1636 then if h5 : i.val < 1634 then if h6 : i.val < 1633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨1632, of_decide_eq_true rfl⟩).symm (satisfies1632 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1633, of_decide_eq_true rfl⟩).symm (satisfies1633 X) else if h6 : i.val < 1635 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1634, of_decide_eq_true rfl⟩).symm (satisfies1634 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1635, of_decide_eq_true rfl⟩).symm (satisfies1635 X) else if h5 : i.val < 1638 then if h6 : i.val < 1637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨1636, of_decide_eq_true rfl⟩).symm (satisfies1636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨1637, of_decide_eq_true rfl⟩).symm (satisfies1637 X) else if h6 : i.val < 1639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1638, of_decide_eq_true rfl⟩).symm (satisfies1638 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1639, of_decide_eq_true rfl⟩).symm (satisfies1639 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1640 ≤ i.val) (hhi : i.val < 1730) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1685 then if h1 : i.val < 1662 then if h2 : i.val < 1651 then if h3 : i.val < 1645 then if h4 : i.val < 1642 then if h5 : i.val < 1641 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨1640, of_decide_eq_true rfl⟩).symm (satisfies1640 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1641, of_decide_eq_true rfl⟩).symm (satisfies1641 X) else if h5 : i.val < 1643 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1642, of_decide_eq_true rfl⟩).symm (satisfies1642 X) else if h6 : i.val < 1644 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1643, of_decide_eq_true rfl⟩).symm (satisfies1643 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1644, of_decide_eq_true rfl⟩).symm (satisfies1644 X) else if h4 : i.val < 1648 then if h5 : i.val < 1646 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1645, of_decide_eq_true rfl⟩).symm (satisfies1645 X) else if h6 : i.val < 1647 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1646, of_decide_eq_true rfl⟩).symm (satisfies1646 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1647, of_decide_eq_true rfl⟩).symm (satisfies1647 X) else if h5 : i.val < 1649 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1648, of_decide_eq_true rfl⟩).symm (satisfies1648 X) else if h6 : i.val < 1650 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1649, of_decide_eq_true rfl⟩).symm (satisfies1649 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1650, of_decide_eq_true rfl⟩).symm (satisfies1650 X) else if h3 : i.val < 1656 then if h4 : i.val < 1653 then if h5 : i.val < 1652 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1651, of_decide_eq_true rfl⟩).symm (satisfies1651 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1652, of_decide_eq_true rfl⟩).symm (satisfies1652 X) else if h5 : i.val < 1654 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1653, of_decide_eq_true rfl⟩).symm (satisfies1653 X) else if h6 : i.val < 1655 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1654, of_decide_eq_true rfl⟩).symm (satisfies1654 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1655, of_decide_eq_true rfl⟩).symm (satisfies1655 X) else if h4 : i.val < 1659 then if h5 : i.val < 1657 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1656, of_decide_eq_true rfl⟩).symm (satisfies1656 X) else if h6 : i.val < 1658 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1657, of_decide_eq_true rfl⟩).symm (satisfies1657 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1658, of_decide_eq_true rfl⟩).symm (satisfies1658 X) else if h5 : i.val < 1660 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1659, of_decide_eq_true rfl⟩).symm (satisfies1659 X) else if h6 : i.val < 1661 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1660, of_decide_eq_true rfl⟩).symm (satisfies1660 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1661, of_decide_eq_true rfl⟩).symm (satisfies1661 X) else if h2 : i.val < 1673 then if h3 : i.val < 1667 then if h4 : i.val < 1664 then if h5 : i.val < 1663 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨1662, of_decide_eq_true rfl⟩).symm (satisfies1662 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1663, of_decide_eq_true rfl⟩).symm (satisfies1663 X) else if h5 : i.val < 1665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1664, of_decide_eq_true rfl⟩).symm (satisfies1664 X) else if h6 : i.val < 1666 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1665, of_decide_eq_true rfl⟩).symm (satisfies1665 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1666, of_decide_eq_true rfl⟩).symm (satisfies1666 X) else if h4 : i.val < 1670 then if h5 : i.val < 1668 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1667, of_decide_eq_true rfl⟩).symm (satisfies1667 X) else if h6 : i.val < 1669 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1668, of_decide_eq_true rfl⟩).symm (satisfies1668 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1669, of_decide_eq_true rfl⟩).symm (satisfies1669 X) else if h5 : i.val < 1671 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1670, of_decide_eq_true rfl⟩).symm (satisfies1670 X) else if h6 : i.val < 1672 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1671, of_decide_eq_true rfl⟩).symm (satisfies1671 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1672, of_decide_eq_true rfl⟩).symm (satisfies1672 X) else if h3 : i.val < 1679 then if h4 : i.val < 1676 then if h5 : i.val < 1674 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1673, of_decide_eq_true rfl⟩).symm (satisfies1673 X) else if h6 : i.val < 1675 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1674, of_decide_eq_true rfl⟩).symm (satisfies1674 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1675, of_decide_eq_true rfl⟩).symm (satisfies1675 X) else if h5 : i.val < 1677 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1676, of_decide_eq_true rfl⟩).symm (satisfies1676 X) else if h6 : i.val < 1678 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1677, of_decide_eq_true rfl⟩).symm (satisfies1677 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1678, of_decide_eq_true rfl⟩).symm (satisfies1678 X) else if h4 : i.val < 1682 then if h5 : i.val < 1680 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1679, of_decide_eq_true rfl⟩).symm (satisfies1679 X) else if h6 : i.val < 1681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1680, of_decide_eq_true rfl⟩).symm (satisfies1680 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1681, of_decide_eq_true rfl⟩).symm (satisfies1681 X) else if h5 : i.val < 1683 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1682, of_decide_eq_true rfl⟩).symm (satisfies1682 X) else if h6 : i.val < 1684 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1683, of_decide_eq_true rfl⟩).symm (satisfies1683 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨1684, of_decide_eq_true rfl⟩).symm (satisfies1684 X) else if h1 : i.val < 1707 then if h2 : i.val < 1696 then if h3 : i.val < 1690 then if h4 : i.val < 1687 then if h5 : i.val < 1686 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨1685, of_decide_eq_true rfl⟩).symm (satisfies1685 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1686, of_decide_eq_true rfl⟩).symm (satisfies1686 X) else if h5 : i.val < 1688 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1687, of_decide_eq_true rfl⟩).symm (satisfies1687 X) else if h6 : i.val < 1689 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1688, of_decide_eq_true rfl⟩).symm (satisfies1688 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1689, of_decide_eq_true rfl⟩).symm (satisfies1689 X) else if h4 : i.val < 1693 then if h5 : i.val < 1691 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1690, of_decide_eq_true rfl⟩).symm (satisfies1690 X) else if h6 : i.val < 1692 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1691, of_decide_eq_true rfl⟩).symm (satisfies1691 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1692, of_decide_eq_true rfl⟩).symm (satisfies1692 X) else if h5 : i.val < 1694 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1693, of_decide_eq_true rfl⟩).symm (satisfies1693 X) else if h6 : i.val < 1695 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1694, of_decide_eq_true rfl⟩).symm (satisfies1694 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1695, of_decide_eq_true rfl⟩).symm (satisfies1695 X) else if h3 : i.val < 1701 then if h4 : i.val < 1698 then if h5 : i.val < 1697 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1696, of_decide_eq_true rfl⟩).symm (satisfies1696 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1697, of_decide_eq_true rfl⟩).symm (satisfies1697 X) else if h5 : i.val < 1699 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1698, of_decide_eq_true rfl⟩).symm (satisfies1698 X) else if h6 : i.val < 1700 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1699, of_decide_eq_true rfl⟩).symm (satisfies1699 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1700, of_decide_eq_true rfl⟩).symm (satisfies1700 X) else if h4 : i.val < 1704 then if h5 : i.val < 1702 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1701, of_decide_eq_true rfl⟩).symm (satisfies1701 X) else if h6 : i.val < 1703 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1702, of_decide_eq_true rfl⟩).symm (satisfies1702 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1703, of_decide_eq_true rfl⟩).symm (satisfies1703 X) else if h5 : i.val < 1705 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1704, of_decide_eq_true rfl⟩).symm (satisfies1704 X) else if h6 : i.val < 1706 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1705, of_decide_eq_true rfl⟩).symm (satisfies1705 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨1706, of_decide_eq_true rfl⟩).symm (satisfies1706 X) else if h2 : i.val < 1718 then if h3 : i.val < 1712 then if h4 : i.val < 1709 then if h5 : i.val < 1708 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨1707, of_decide_eq_true rfl⟩).symm (satisfies1707 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨1708, of_decide_eq_true rfl⟩).symm (satisfies1708 X) else if h5 : i.val < 1710 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1709, of_decide_eq_true rfl⟩).symm (satisfies1709 X) else if h6 : i.val < 1711 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1710, of_decide_eq_true rfl⟩).symm (satisfies1710 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1711, of_decide_eq_true rfl⟩).symm (satisfies1711 X) else if h4 : i.val < 1715 then if h5 : i.val < 1713 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1712, of_decide_eq_true rfl⟩).symm (satisfies1712 X) else if h6 : i.val < 1714 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1713, of_decide_eq_true rfl⟩).symm (satisfies1713 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1714, of_decide_eq_true rfl⟩).symm (satisfies1714 X) else if h5 : i.val < 1716 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1715, of_decide_eq_true rfl⟩).symm (satisfies1715 X) else if h6 : i.val < 1717 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1716, of_decide_eq_true rfl⟩).symm (satisfies1716 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨1717, of_decide_eq_true rfl⟩).symm (satisfies1717 X) else if h3 : i.val < 1724 then if h4 : i.val < 1721 then if h5 : i.val < 1719 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨1718, of_decide_eq_true rfl⟩).symm (satisfies1718 X) else if h6 : i.val < 1720 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1719, of_decide_eq_true rfl⟩).symm (satisfies1719 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1720, of_decide_eq_true rfl⟩).symm (satisfies1720 X) else if h5 : i.val < 1722 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1721, of_decide_eq_true rfl⟩).symm (satisfies1721 X) else if h6 : i.val < 1723 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1722, of_decide_eq_true rfl⟩).symm (satisfies1722 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨1723, of_decide_eq_true rfl⟩).symm (satisfies1723 X) else if h4 : i.val < 1727 then if h5 : i.val < 1725 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨1724, of_decide_eq_true rfl⟩).symm (satisfies1724 X) else if h6 : i.val < 1726 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1725, of_decide_eq_true rfl⟩).symm (satisfies1725 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨1726, of_decide_eq_true rfl⟩).symm (satisfies1726 X) else if h5 : i.val < 1728 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨1727, of_decide_eq_true rfl⟩).symm (satisfies1727 X) else if h6 : i.val < 1729 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨1728, of_decide_eq_true rfl⟩).symm (satisfies1728 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨1729, of_decide_eq_true rfl⟩).symm (satisfies1729 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[1384, 1730)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 1384 ≤ i.val) (hhi : i.val < 1730) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 1512 then chunk0 X i hlo h0 else if h1 : i.val < 1640 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard04
