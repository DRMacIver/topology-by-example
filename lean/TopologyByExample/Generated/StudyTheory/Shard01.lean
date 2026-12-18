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
import TopologyByExample.ForbiddenTriples.Cardinals
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalTransitive
import TopologyByExample.ForbiddenTriples.SeparationRadial
import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
import TopologyByExample.Theorems.AbelianOrbitFinite
import TopologyByExample.Theorems.ArcConnectedExamples
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcJoining
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
import TopologyByExample.Theorems.CdhOrbits
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactAbelianAction
import TopologyByExample.Theorems.CompactAbelianFinite
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactBihomogeneity
import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactLocalInfiniteOrder
import TopologyByExample.Theorems.CompactOpenBasisChoquet
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactUniqueEffros
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompleteLocallyConnected
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyMetrizableScatteredCard
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.CompletelyNormalConnectedScattered
import TopologyByExample.Theorems.ConnectedCardinality
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CoreCompactNormal
import TopologyByExample.Theorems.CountableBaireCoherence
import TopologyByExample.Theorems.CountableClopenComponents
import TopologyByExample.Theorems.CountableClopenCovers
import TopologyByExample.Theorems.CountableClopens
import TopologyByExample.Theorems.CountableCoherentDirected
import TopologyByExample.Theorems.CountableCompactBasis
import TopologyByExample.Theorems.CountableCompactHausdorff
import TopologyByExample.Theorems.CountableDimension
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.CountableOpenOrbits
import TopologyByExample.Theorems.CountableScottSobriety
import TopologyByExample.Theorems.CountableSharpAction
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountableSpreadGDelta
import TopologyByExample.Theorems.CountableT1Metacompact
import TopologyByExample.Theorems.CountablyInfinite
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HarvestedImplications
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LocalOrder
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyConnectedOrder
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NoetherianScott
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.OpenOrbitDomain
import TopologyByExample.Theorems.OpenOrbitSeparation
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderHSpace
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesCompactness
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesGlue
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.PunctiformActions
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.ScatteredActions
import TopologyByExample.Theorems.ScatteredObstructions
import TopologyByExample.Theorems.ScatteredStudyObstructions
import TopologyByExample.Theorems.ScottCompleteLattice
import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SierpinskiRationals
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SigmaRelativelyCompact
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SmallPropertySets
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SubmetrizableCccCard
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TightP
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TripleCuts
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WeightBounds

/-!
# Shared study theory proof shard 01 (clauses 346..691)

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
namespace TopologyByExample.Generated.StudyTheory.Shard01
universe u
open Set Filter Topology Cardinal
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule346 (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [FirstCountableTopology X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact h2
private theorem clause346 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(FirstCountableTopology X) ∨ (TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h2 ↦ Or.inr (@rule346 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies346 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause346 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule347 (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.HereditarilyParacompactSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable h2
private theorem clause347 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ (FirstCountableTopology X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h2 ↦ Or.inr (@rule347 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies347 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause347 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule348 (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.exists_completeLinearOrder_of_compactSpace h2
private theorem clause348 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule348 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies348 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause348 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule349 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.TorsionHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_abelian_torsion_finiteOrbits
private theorem clause349 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ (Finite X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h4 ↦ Or.inr (@rule349 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies349 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause349 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule350 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_dyadic
private theorem clause350 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.DyadicSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule350 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies350 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause350 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule351 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact
private theorem clause351 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (TopologyByExample.EberleinCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule351 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies351 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause351 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule352 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_slh_torsion
private theorem clause352 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule352 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies352 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause352 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule353 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.compact_metrizable_uniquelyHomogeneous_discrete
private theorem clause353 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr (@rule353 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies353 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause353 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule354 (X : Type u) [TopologicalSpace X] [CompactSpace X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace
private theorem clause354 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(NormalSpace X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule354 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies354 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause354 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule355 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T329 _ _ inferInstance h2 hn)
private theorem clause355 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule355 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies355 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause355 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule356 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.LocallyOrderableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T300 _ _ inferInstance h2 hn)
private theorem clause356 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.LocallyOrderableSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule356 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies356 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause356 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule357 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T165 _ _ inferInstance h2 hn)
private theorem clause357 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.Develop.Semi X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule357 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies357 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause357 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule358 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T766 _ _ inferInstance h2 hn)
private theorem clause358 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h1 ↦ Or.inr (@rule358 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies358 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause358 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule359 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance
private theorem clause359 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr (@rule359 X t h0)) Or.inl
private theorem satisfies359 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause359 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule360 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] [TopologyByExample.LocallyHausdorffSpace X] :
    T2Space X :=
    TopologyByExample.SatF.t2Space_of_k2h_locallyHausdorff_prespectral
private theorem clause360 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬(TopologyByExample.CompactTests.KTwoHausdorff X) ∨ ¬(TopologyByExample.LocallyHausdorffSpace X) ∨ (T2Space X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KTwoHausdorff X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyHausdorffSpace X)).elim (fun h2 ↦ Or.inr (@rule360 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies360 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause360 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule361 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [QuasiSober X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.SatM.stronglyChoquetSpace_of_prespectral_quasiSober
private theorem clause361 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬(QuasiSober X) ∨ (TopologyByExample.StronglyChoquetSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (QuasiSober X)).elim (fun h1 ↦ Or.inr (@rule361 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies361 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause361 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule362 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular
private theorem clause362 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬(RegularSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (RegularSpace X)).elim (fun h1 ↦ Or.inr (@rule362 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies362 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause362 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule363 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SecondScott.soberSpace_of_compactOpenBasis
private theorem clause363 (X : Type u) [t : TopologicalSpace X] : ¬(PrespectralSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (PrespectralSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h2 ↦ Or.inr (@rule363 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies363 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause363 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule364 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.compact_punctiform_totallyDisconnected
private theorem clause364 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h1 ↦ Or.inr (@rule364 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies364 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause364 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule365 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered
private theorem clause365 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule365 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies365 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause365 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule366 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_coherent
private theorem clause366 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.SoberSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(PrespectralSpace X) ∨ (SpectralSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SoberSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (PrespectralSpace X)).elim (fun h3 ↦ Or.inr (@rule366 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies366 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause366 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule367 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_compactSpace_t0Space
private theorem clause367 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.HasClosedPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule367 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies367 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause367 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule368 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_compact_t0_openOrbits
private theorem clause368 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T0Space X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (T1Space X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h2 ↦ Or.inr (@rule368 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies368 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause368 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule369 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T1Space X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1
private theorem clause369 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.CutPointSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule369 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies369 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause369 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule370 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
private theorem clause370 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.BiconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.BiconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule370 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies370 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause370 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule371 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight h3
private theorem clause371 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Cardinal.mk X ≤ Cardinal.continuum) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Cardinal.mk X ≤ Cardinal.continuum)).elim (fun h2 ↦ Or.inr (@rule371 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies371 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause371 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule372 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h4 : ¬(TopologyByExample.ContainsBetaNat X)) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum h3 h4
private theorem clause372 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.ContainsBetaNat X)).elim Or.inl (fun h3 ↦ Or.inr (@rule372 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies372 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause372 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule373 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [SequentialSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn
private theorem clause373 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(CompletelyNormalSpace X) ∨ ¬(SequentialSpace X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SequentialSpace X)).elim (fun h3 ↦ Or.inr (@rule373 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies373 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause373 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule374 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.CountableCompactHausdorff.finitelyManyOrbits_of_compact_t2_countable_finiteCBRank
private theorem clause374 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Countable X) ∨ ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h3 ↦ Or.inr (@rule374 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies374 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause374 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule375 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.CountableCompactHausdorff.ordinalTopologySpace_of_compact_t2_countable
private theorem clause375 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Countable X) ∨ (TopologyByExample.OrdinalTopologySpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h2 ↦ Or.inr (@rule375 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies375 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause375 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule376 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_countable_scattered
private theorem clause376 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(Countable X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h2 ↦ Or.inr (@rule376 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies376 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause376 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule377 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
private theorem clause377 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h3 ↦ Or.inr (@rule377 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies377 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause377 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule378 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum h4
private theorem clause378 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(FrechetUrysohnSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h3 ↦ Or.inr (@rule378 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies378 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause378 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule379 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
private theorem clause379 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h2 ↦ Or.inr (@rule379 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies379 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause379 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule380 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein
private theorem clause380 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.EberleinCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h3 ↦ Or.inr (@rule380 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies380 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause380 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule381 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_admitsGroup
private theorem clause381 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h5 ↦ False.elim (h4 (@rule381 X t h0 h1 h2 h3 h5))) id)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies381 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) (clause381 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule382 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_finite
private theorem clause382 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule382 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies382 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause382 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule383 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_countableHomeo_finite
private theorem clause383 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule383 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies383 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause383 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule384 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
private theorem clause384 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h3 ↦ Or.inr (@rule384 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies384 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause384 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule385 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup
private theorem clause385 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.CompactOpenHomeoGroup X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule385 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies385 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause385 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule386 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact
private theorem clause386 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.ConnectedQuasicomponents X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule386 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies386 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause386 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule387 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
private theorem clause387 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (NormalSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule387 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies387 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause387 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule388 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : ¬(Finite X)) :
    ¬(TopologyByExample.TorontoSpace X) :=
    TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite h3
private theorem clause388 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (Finite X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h2 ↦ Or.inr (@rule388 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies388 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause388 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule389 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace.MetrizableSpace X] [ZeroDimensionalSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.compact_t2_metrizable_zeroDimensional_linearlyOrderable
private theorem clause389 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h3 ↦ Or.inr (@rule389 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies389 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause389 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule390 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered h3
private theorem clause390 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.ScatteredSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim Or.inl (fun h2 ↦ Or.inr (@rule390 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies390 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause390 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule391 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.RadialSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum h4
private theorem clause391 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.RadialSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.RadialSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h3 ↦ Or.inr (@rule391 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies391 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause391 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule392 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable
private theorem clause392 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ ¬(FirstCountableTopology X) ∨ (Countable X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h3 ↦ Or.inr (@rule392 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies392 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause392 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule393 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_seqCompact
private theorem clause393 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule393 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies393 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause393 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule394 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeqCompactSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_seqCompact_ccc_weightAtMostContinuum h4
private theorem clause394 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(SeqCompactSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h3 ↦ Or.inr (@rule394 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies394 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause394 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule395 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.compact_t2_uniquelyHomogeneous_admitsGroup_discrete
private theorem clause395 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ (DiscreteTopology X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim (fun h3 ↦ Or.inr (@rule395 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies395 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause395 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule396 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_compact
private theorem clause396 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (TopologyByExample.HasFocalPoint X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasFocalPoint X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule396 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies396 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause396 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule397 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace
private theorem clause397 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (SeqCompactSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule397 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies397 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause397 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule398 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible
private theorem clause398 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(TopologyByExample.UltraconnectedSpace X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule398 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies398 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause398 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule399 (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5
private theorem clause399 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim Or.inl (fun h5 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h6 ↦ False.elim (h5 (@rule399 X t h0 h1 h2 h3 h4 h6))) id)))))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies399 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause399 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule400 (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h5
private theorem clause400 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) ∨ ¬(Nonempty X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.AdmitsTopologicalGroupStructure X)).elim Or.inl (fun h5 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h6 ↦ False.elim (h5 (@rule400 X t h0 h1 h2 h3 h4 h6))) id)))))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies400 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) h)) h)) (clause400 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule401 (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_rigid_discrete h5
private theorem clause401 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.HasIsolatedPoint X) ∨ ¬(TopologyByExample.RigidSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h2 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim Or.inl (fun h4 ↦ Or.inr ((Classical.em (TopologyByExample.RigidSpace X)).elim (fun h5 ↦ Or.inr (@rule401 X t h0 h1 h2 h3 h4 h5)) Or.inl)))) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies401 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) h)) (clause401 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule402 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    PrespectralSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T873 _ _ hn h1 inferInstance)
private theorem clause402 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (PrespectralSpace X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule402 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies402 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause402 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule403 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T771 _ _ h1 inferInstance hn)
private theorem clause403 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule403 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies403 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause403 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule404 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HasIsolatedPoint X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T224 _ _ h1 inferInstance hn)
private theorem clause404 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.HasIsolatedPoint X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule404 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies404 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause404 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule405 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T485 _ _ h1 inferInstance hn)
private theorem clause405 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule405 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies405 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause405 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule406 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_exists_completeLinearOrder h1
private theorem clause406 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (CompactSpace X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule406 X t h0)) Or.inl
private theorem satisfies406 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause406 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule407 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.completeLinearlyOrderable_admitsHSpace h1
private theorem clause407 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule407 X t h0)) Or.inl
private theorem satisfies407 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause407 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule408 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1
private theorem clause408 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr (@rule408 X t h0)) Or.inl
private theorem satisfies408 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause408 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule409 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T124 _ _ h1 hn inferInstance)
private theorem clause409 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule409 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies409 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause409 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule410 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.UltraparacompactSpace X] :
    PrespectralSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T634 _ _ hn h1 inferInstance)
private theorem clause410 (X : Type u) [t : TopologicalSpace X] : ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule410 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies410 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨44, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause410 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule411 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.PolishSpaces.completelyMetrizable_countable_scattered
private theorem clause411 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(Countable X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule411 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies411 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause411 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule412 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2)
private theorem clause412 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule412 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies412 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause412 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule413 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T104 _ _ inferInstance h2 hn)
private theorem clause413 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule413 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies413 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause413 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule414 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
private theorem clause414 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (BaireSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule414 X t h0)) Or.inl
private theorem satisfies414 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause414 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule415 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable
private theorem clause415 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologyByExample.CechCompleteSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule415 X t h0)) Or.inl
private theorem satisfies415 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause415 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule416 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_completelyMetrizable
private theorem clause416 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologyByExample.DieudonneCompleteSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule416 X t h0)) Or.inl
private theorem satisfies416 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause416 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule417 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
private theorem clause417 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr (@rule417 X t h0)) Or.inl
private theorem satisfies417 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause417 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule418 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
private theorem clause418 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule418 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies418 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause418 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule419 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)
private theorem clause419 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologyByExample.ScatteredSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim Or.inl (fun h1 ↦ Or.inr (@rule419 X t h0 h1)))) Or.inl
private theorem satisfies419 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause419 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule420 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
private theorem clause420 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule420 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies420 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause420 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule421 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance)
private theorem clause421 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallyDisconnectedSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule421 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies421 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause421 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule422 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace
private theorem clause422 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule422 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies422 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause422 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule423 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatQ.weaklyLocallyCompact_of_completelyNormal
private theorem clause423 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (WeaklyLocallyCompactSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule423 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies423 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause423 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule424 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T255 _ _ inferInstance inferInstance hn)
private theorem clause424 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(ExtremallyDisconnected X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim (fun h1 ↦ Or.inr (@rule424 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies424 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause424 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule425 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] (h2 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T098 _ _ inferInstance h2 hn)
private theorem clause425 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(Finite (TopologicalSpace.Opens X)) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite (TopologicalSpace.Opens X))).elim (fun h1 ↦ Or.inr (@rule425 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies425 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause425 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule426 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) [TopologyByExample.CutPointSpace X] :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T544 _ _ hn h1 inferInstance)
private theorem clause426 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.CutPointSpace X) ∨ ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
  (Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CutPointSpace X)).elim (fun h1 ↦ Or.inr (@rule426 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies426 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause426 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule427 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toCompletelyNormal h1
private theorem clause427 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ (CompletelyNormalSpace X) :=
  (Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule427 X t h0)) Or.inl
private theorem satisfies427 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause427 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule428 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toT2 h1
private theorem clause428 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ (T2Space X) :=
  (Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr (@rule428 X t h0)) Or.inl
private theorem satisfies428 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause428 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule429 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T162 _ _ hn h1 h2)
private theorem clause429 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X ∧ T2Space X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (CompletelyNormalSpace X ∧ T2Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule429 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies429 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨46, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause429 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule430 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.CompletelyNormalSpace.coherentSpace
private theorem clause430 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ (TopologyByExample.CoherentSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule430 X t h0)) Or.inl
private theorem satisfies430 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause430 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule431 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
private theorem clause431 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ (NormalSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr (@rule431 X t h0)) Or.inl
private theorem satisfies431 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause431 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule432 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [LocallyConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyNormal_locallyConnected_scattered
private theorem clause432 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (LocallyPathConnectedSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule432 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies432 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause432 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule433 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T415 _ _ inferInstance inferInstance hn)
private theorem clause433 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(TopologyByExample.StronglyConnectedSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule433 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies433 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause433 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule434 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.completelyRegular_ccc_cozeroComplemented h2
private theorem clause434 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologyByExample.CozeroComplementedSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h1 ↦ Or.inr (@rule434 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies434 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause434 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule435 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ExtremallyDisconnected X :=
    TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3
private theorem clause435 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(TopologyByExample.FSpace X) ∨ ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (ExtremallyDisconnected X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h2 ↦ Or.inr (@rule435 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies435 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause435 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule436 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
private theorem clause436 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ (RegularSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr (@rule436 X t h0)) Or.inl
private theorem satisfies436 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause436 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule437 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T116 _ _ inferInstance hn h2)
private theorem clause437 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.CountablyMetacompactSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule437 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies437 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause437 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule438 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn)
private theorem clause438 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(TopologyByExample.CompactTests.KOmega false X) ∨ (TopologyByExample.ShrinkingSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega false X)).elim (fun h1 ↦ Or.inr (@rule438 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies438 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause438 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule439 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2
private theorem clause439 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule439 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies439 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause439 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule440 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_completelyRegular_strong
private theorem clause440 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(TopologyByExample.StronglyZeroDimensionalSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule440 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies440 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause440 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule441 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
private theorem clause441 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(T0Space X) ∨ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule441 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies441 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause441 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule442 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
private theorem clause442 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(T0Space X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.RealcompactSpace X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h2 ↦ Or.inr (@rule442 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies442 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause442 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule443 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro
private theorem clause443 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyNormalSpace X) ∨ ¬(T2Space X) ∨ (CompletelyNormalSpace X ∧ T2Space X) :=
  (Classical.em (CompletelyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule443 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies443 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause443 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule444 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.intro
private theorem clause444 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(PreconnectedSpace X) ∨ (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule444 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies444 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause444 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule445 (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.intro
private theorem clause445 (X : Type u) [t : TopologicalSpace X] : ¬(NormalSpace X) ∨ ¬(T2Space X) ∨ (NormalSpace X ∧ T2Space X) :=
  (Classical.em (NormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule445 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies445 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause445 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule446 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro
private theorem clause446 (X : Type u) [t : TopologicalSpace X] : ¬(PerfectlyNormalSpace X) ∨ ¬(T1Space X) ∨ (PerfectlyNormalSpace X ∧ T1Space X) :=
  (Classical.em (PerfectlyNormalSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule446 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies446 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause446 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule447 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro
private theorem clause447 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule447 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies447 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause447 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule448 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.intro
private theorem clause448 (X : Type u) [t : TopologicalSpace X] : ¬(RegularSpace X) ∨ ¬(T2Space X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em (RegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule448 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies448 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause448 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule449 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro
private theorem clause449 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule449 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies449 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause449 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule450 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.intro
private theorem clause450 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X) ∨ ¬(T2Space X) ∨ ¬(ExtremallyDisconnected X) ∨ (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :=
  (Classical.em (CompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (ExtremallyDisconnected X)).elim (fun h2 ↦ Or.inr (@rule450 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies450 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause450 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule451 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro
private theorem clause451 (X : Type u) [t : TopologicalSpace X] : ¬(CompletelyRegularSpace X) ∨ ¬(T2Space X) ∨ (CompletelyRegularSpace X ∧ T2Space X) :=
  (Classical.em (CompletelyRegularSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule451 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies451 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause451 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule452 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_compact_homogeneous_embeddableInRealLine_subsingleton
private theorem clause452 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (Subsingleton X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h3 ↦ Or.inr (@rule452 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies452 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause452 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule453 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.connected_compact_nonempty_embeddableInRealLine_fixedPointProperty
private theorem clause453 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(CompactSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (TopologyByExample.FixedPointProperty X) ∨ ¬(Nonempty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.FixedPointProperty X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule453 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies453 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause453 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule454 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2
private theorem clause454 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule454 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies454 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause454 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule455 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable
private theorem clause455 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(Countable X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Countable X)).elim (fun h1 ↦ Or.inr (@rule455 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies455 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause455 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule456 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_contractible
private theorem clause456 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (ContractibleSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h2 ↦ Or.inr (@rule456 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies456 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause456 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule457 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_dispersionPoint
private theorem clause457 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasDispersionPoint X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h2 ↦ Or.inr (@rule457 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies457 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause457 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule458 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_fpp
private theorem clause458 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h2 ↦ Or.inr (@rule458 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies458 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause458 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule459 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_group
private theorem clause459 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(DiscreteTopology X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h2 ↦ Or.inr (@rule459 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies459 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause459 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule460 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable
private theorem clause460 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule460 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies460 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause460 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule461 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyCompact
private theorem clause461 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule461 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies461 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause461 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule462 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected
private theorem clause462 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr (@rule462 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies462 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause462 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule463 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.SatV1.hasCutPoint_of_generalizedOrdered h2
private theorem clause463 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ (Subsingleton X) ∨ ¬(TopologyByExample.GeneralizedOrderedSpace X) ∨ (TopologyByExample.HasCutPoint X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.GeneralizedOrderedSpace X)).elim (fun h2 ↦ Or.inr (@rule463 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies463 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨115, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause463 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule464 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_connected
private theorem clause464 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule464 X t h0)) Or.inl
private theorem satisfies464 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause464 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule465 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2
private theorem clause465 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Cardinal.mk X < Cardinal.continuum)).elim (fun h1 ↦ Or.inr (@rule465 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies465 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause465 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule466 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3
private theorem clause466 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ (Subsingleton X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.HasCutPoint X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule466 X t h0 h1 h2)) Or.inl)))) Or.inl
private theorem satisfies466 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause466 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule467 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology
private theorem clause467 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (LocallyCompactSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule467 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies467 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause467 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule468 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine h2
private theorem clause468 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr (@rule468 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies468 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause468 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule469 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected
private theorem clause469 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.LocallyArcConnectedSpace X) ∨ ¬(T2Space X) ∨ (TopologyByExample.ArcConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyArcConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule469 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies469 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause469 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule470 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact
private theorem clause470 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h2 ↦ Or.inr (@rule470 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies470 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause470 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule471 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous
private theorem clause471 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.BihomogeneousSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h4 ↦ Or.inr (@rule471 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies471 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause471 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule472 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected
private theorem clause472 (X : Type u) [t : TopologicalSpace X] : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (LocallyConnectedSpace X) :=
  (Classical.em (TopologicalSpace.IsCompletelyMetrizableSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h4 ↦ Or.inr (@rule472 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies472 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause472 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule473 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
private theorem clause473 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(LocallyConnectedSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyConnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h2 ↦ Or.inr (@rule473 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies473 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause473 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule474 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T183 _ _ inferInstance h2 hn)
private theorem clause474 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.LocalModels.Variable true X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h1 ↦ Or.inr (@rule474 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies474 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause474 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule475 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace
private theorem clause475 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule475 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies475 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause475 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule476 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible
private theorem clause476 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.EmbeddableInRealLine X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.EmbeddableInRealLine X)).elim (fun h1 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h3 ↦ False.elim (h2 (@rule476 X t h0 h1 h3))) id)))) Or.inl)) Or.inl
private theorem satisfies476 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause476 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule477 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible h2
private theorem clause477 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (ContractibleSpace X) ∨ ¬(Nonempty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (ContractibleSpace X)).elim Or.inl (fun h3 ↦ Or.inr ((Classical.em (Nonempty X)).elim (fun h4 ↦ False.elim (h3 (@rule477 X t h0 h1 h2 h4))) id)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies477 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) h)) (clause477 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule478 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T550 _ _ inferInstance h2 hn)
private theorem clause478 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∨ (TopologyByExample.PseudocompactSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .omega .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule478 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies478 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause478 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule479 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.CoverGames.strongly_connected h2
private theorem clause479 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .sequence X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .sequence X)).elim (fun h1 ↦ Or.inr (@rule479 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies479 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause479 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule480 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
private theorem clause480 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SecondCountableTopology X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∨ (TopologyByExample.HomogeneousSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SecondCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDenseHomogeneousSpace X)).elim (fun h3 ↦ Or.inr (@rule480 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies480 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause480 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule481 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SeqCompactSpace X] (h3 : ¬(Subsingleton X)) (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPoint_of_linearlyOrderable h3 h4
private theorem clause481 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(SeqCompactSpace X) ∨ (Subsingleton X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.FixedPointProperty X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (Subsingleton X)).elim Or.inl (fun h2 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h3 ↦ Or.inr (@rule481 X t h0 h1 h2 h3)) Or.inl)))) Or.inl)) Or.inl
private theorem satisfies481 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause481 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule482 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.SatM.lindelofSpace_of_preconnected_stronglyParacompact
private theorem clause482 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TopologyByExample.StronglyParacompactSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule482 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies482 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause482 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule483 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
private theorem clause483 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.HasIsolatedPoint X) ∨ (Subsingleton X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HasIsolatedPoint X)).elim (fun h2 ↦ Or.inr (@rule483 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies483 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause483 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule484 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] (h4 : ¬(TopologyByExample.NowhereLocallyCompactSpace X)) :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h4
private theorem clause484 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.PunctiformSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace X) ∨ (Subsingleton X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.PunctiformSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).elim Or.inl (fun h3 ↦ Or.inr (@rule484 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies484 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause484 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule485 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace
private theorem clause485 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule485 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies485 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause485 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule486 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected
private theorem clause486 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule486 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies486 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause486 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule487 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace
private theorem clause487 (X : Type u) [t : TopologicalSpace X] : ¬(PreconnectedSpace X) ∨ ¬(ZeroDimensionalSpace X) ∨ (IndiscreteTopology X) :=
  (Classical.em (PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ZeroDimensionalSpace X)).elim (fun h1 ↦ Or.inr (@rule487 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies487 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨50, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause487 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule488 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
private theorem clause488 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.AnticompactSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule488 X t h0)) Or.inl
private theorem satisfies488 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause488 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule489 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
private theorem clause489 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule489 X t h0)) Or.inl
private theorem satisfies489 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause489 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule490 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
private theorem clause490 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(CompletelyNormalSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule490 X t h0)) Or.inl
private theorem satisfies490 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause490 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule491 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
private theorem clause491 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule491 X t h0)) Or.inl
private theorem satisfies491 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause491 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule492 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(HereditarilyLindelofSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat
private theorem clause492 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(HereditarilyLindelofSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule492 X t h0)) Or.inl
private theorem satisfies492 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause492 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule493 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.HereditarilyParacompactSpace X) :=
    TopologyByExample.containsBetaNat_not_hereditarilyParacompact
private theorem clause493 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule493 X t h0)) Or.inl
private theorem satisfies493 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause493 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule494 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_noetherianSpace_of_containsBetaNat
private theorem clause494 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologicalSpace.NoetherianSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule494 X t h0)) Or.inl
private theorem satisfies494 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause494 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule495 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.PSpace X) :=
    TopologyByExample.containsBetaNat_not_pSpace
private theorem clause495 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.PSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule495 X t h0)) Or.inl
private theorem satisfies495 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause495 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule496 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.RadialSpace X) :=
    TopologyByExample.containsBetaNat_not_radialSpace
private theorem clause496 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.RadialSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule496 X t h0)) Or.inl
private theorem satisfies496 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause496 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule497 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat
private theorem clause497 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule497 X t h0)) Or.inl
private theorem satisfies497 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause497 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule498 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.SubmetrizableSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat
private theorem clause498 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr (@rule498 X t h0)) Or.inl
private theorem satisfies498 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) (clause498 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule499 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
private theorem clause499 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.ContainsBetaNat X) ∨ ¬(T2Space X) ∨ ¬(SeqCompactSpace X) :=
  (Classical.em (TopologyByExample.ContainsBetaNat X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr (@rule499 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies499 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause499 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule500 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1
private theorem clause500 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ (CompactSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule500 X t h0)) Or.inl
private theorem satisfies500 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause500 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule501 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1
private theorem clause501 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ (PreconnectedSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule501 X t h0)) Or.inl
private theorem satisfies501 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause501 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule502 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1
private theorem clause502 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ (T2Space X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr (@rule502 X t h0)) Or.inl
private theorem satisfies502 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause502 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule503 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T615 _ _ hn h1 inferInstance)
private theorem clause503 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyPseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule503 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies503 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause503 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule504 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T147 _ _ h1 hn h2)
private theorem clause504 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.LocallyPseudoMetrizableSpace X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule504 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies504 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause504 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule505 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T798 _ _ h1 hn inferInstance)
private theorem clause505 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule505 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies505 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause505 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule506 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.UltraparacompactSpace X] :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T196 _ _ h1 hn inferInstance)
private theorem clause506 (X : Type u) [t : TopologicalSpace X] : ¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (Subsingleton X) :=
  (Classical.em (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule506 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies506 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨52, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause506 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule507 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T827 _ _ hn inferInstance inferInstance)
private theorem clause507 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule507 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies507 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause507 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule508 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T363 _ _ inferInstance inferInstance hn)
private theorem clause508 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(Nontrivial X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h1 ↦ Or.inr (@rule508 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies508 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause508 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule509 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic
private theorem clause509 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.AcyclicSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule509 X t h0)) Or.inl
private theorem satisfies509 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause509 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule510 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.contractible_aspherical
private theorem clause510 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.AsphericalSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule510 X t h0)) Or.inl
private theorem satisfies510 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause510 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule511 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.PolishSpaces.contractible_pathPreconnected
private theorem clause511 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.PathPreconnectedSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule511 X t h0)) Or.inl
private theorem satisfies511 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause511 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule512 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
private theorem clause512 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.RationallyAcyclicSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule512 X t h0)) Or.inl
private theorem satisfies512 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause512 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule513 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected
private theorem clause513 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (SimplyConnectedSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule513 X t h0)) Or.inl
private theorem satisfies513 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause513 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule514 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.LocalHomotopy.weakContractible_of_contractible
private theorem clause514 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule514 X t h0)) Or.inl
private theorem satisfies514 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause514 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule515 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_contractible
private theorem clause515 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr (@rule515 X t h0)) Or.inl
private theorem satisfies515 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause515 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule516 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
private theorem clause516 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule516 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies516 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause516 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule517 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.secondCountableTopology_of_contractibleSpace_orderTopology
private theorem clause517 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (SecondCountableTopology X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule517 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies517 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause517 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule518 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SigmaCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.sigmaCompactSpace_of_contractibleSpace_orderTopology
private theorem clause518 (X : Type u) [t : TopologicalSpace X] : ¬(ContractibleSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (SigmaCompactSpace X) :=
  (Classical.em (ContractibleSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule518 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies518 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨53, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause518 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule519 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.SatQ.locallyCompact_of_hereditarilyParacompact
private theorem clause519 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.HereditarilyParacompactSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilyParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule519 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies519 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨54, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause519 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule520 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [LindelofSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.SatE.coreCompact_lindelof_sigmaRelative
private theorem clause520 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(LindelofSpace X) ∨ (TopologyByExample.CoverGames.SigmaRelative X) :=
  (Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (LindelofSpace X)).elim (fun h1 ↦ Or.inr (@rule520 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies520 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨54, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause520 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule521 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [ParacompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_paracompact
private theorem clause521 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(ParacompactSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (ParacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule521 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies521 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨54, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause521 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule522 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_shrinking
private theorem clause522 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.ShrinkingSpace X) ∨ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
  (Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ShrinkingSpace X)).elim (fun h1 ↦ Or.inr (@rule522 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies522 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨54, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause522 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule523 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [TopologyByExample.CoreCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_coreCompactSpace
private theorem clause523 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.PSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (TopologyByExample.PSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h2 ↦ Or.inr (@rule523 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies523 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause523 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule524 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [PreconnectedSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_preconnected_linearlyOrderable_separable h3
private theorem clause524 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(PreconnectedSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (PreconnectedSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h2 ↦ Or.inr (@rule524 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies524 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause524 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule525 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
private theorem clause525 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule525 X t h0)) Or.inl
private theorem satisfies525 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause525 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule526 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group
private theorem clause526 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule526 X t h0)) Or.inl
private theorem satisfies526 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause526 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule527 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
private theorem clause527 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ (FrechetUrysohnSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule527 X t h0)) Or.inl
private theorem satisfies527 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause527 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule528 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.PointGames.corson_proximal
private theorem clause528 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ (TopologyByExample.ProximalSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule528 X t h0)) Or.inl
private theorem satisfies528 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause528 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule529 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
private theorem clause529 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ (T2Space X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr (@rule529 X t h0)) Or.inl
private theorem satisfies529 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause529 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule530 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_linearlyOrderable_metrizable h2
private theorem clause530 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule530 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies530 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause530 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule531 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T752 _ _ inferInstance hn h2)
private theorem clause531 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.FiniteDimensionalSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule531 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies531 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause531 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule532 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T751 _ _ inferInstance h2 hn)
private theorem clause532 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoverGames.Wins .point .one .current X)).elim (fun h1 ↦ Or.inr (@rule532 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies532 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause532 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule533 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_scattered_eberleinCompact
private theorem clause533 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.ScatteredSpace X) ∨ (TopologyByExample.EberleinCompactSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScatteredSpace X)).elim (fun h1 ↦ Or.inr (@rule533 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies533 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause533 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule534 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable
private theorem clause534 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologicalSpace.MetrizableSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule534 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies534 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause534 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule535 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)
private theorem clause535 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.UltraparacompactSpace X) ∨ (TotallySeparatedSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UltraparacompactSpace X)).elim (fun h1 ↦ Or.inr (@rule535 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies535 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause535 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule536 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T472 _ _ hn inferInstance h2)
private theorem clause536 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule536 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies536 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause536 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule537 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.RadialMore.Weak X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T095 _ _ inferInstance inferInstance hn)
private theorem clause537 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.RadialMore.Weak X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RadialMore.Weak X)).elim (fun h1 ↦ Or.inr (@rule537 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies537 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause537 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule538 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
private theorem clause538 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CorsonCompactSpace X) ∨ ¬(TopologyByExample.WeightAtMostContinuum X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CorsonCompactSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.WeightAtMostContinuum X)).elim (fun h1 ↦ Or.inr (@rule538 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies538 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨55, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause538 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule539 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T650 _ _ h1 inferInstance hn)
private theorem clause539 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ ¬(TopologyByExample.FiniteCantorBendixsonRankSpace X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteCantorBendixsonRankSpace X)).elim (fun h1 ↦ Or.inr (@rule539 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies539 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause539 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule540 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.network h1
private theorem clause540 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.CountableNetwork X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr (@rule540 X t h0)) Or.inl
private theorem satisfies540 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause540 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule541 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1
private theorem clause541 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ (RegularSpace X ∧ T2Space X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr (@rule541 X t h0)) Or.inl
private theorem satisfies541 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause541 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule542 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T737 _ _ h1 h2 hn)
private theorem clause542 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (SequentialSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule542 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies542 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause542 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule543 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [TopologyByExample.CompactTests.KThree X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T075 _ _ h1 inferInstance hn)
private theorem clause543 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ ¬(TopologyByExample.CompactTests.KThree X) ∨ (SequentialSpace X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KThree X)).elim (fun h1 ↦ Or.inr (@rule543 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies543 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause543 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule544 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T170 _ _ h1 hn h2)
private theorem clause544 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (TopologyByExample.EmbedsInWGroup X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule544 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies544 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause544 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule545 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T118 _ _ h1 h2 hn)
private theorem clause545 (X : Type u) [t : TopologicalSpace X] : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∨ ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∨ (TopologyByExample.Develop.Semi X) :=
  (Classical.em ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))).elim (fun h1 ↦ Or.inr (@rule545 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies545 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨56, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause545 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule546 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_countable_of_arcConnectedSpace
private theorem clause546 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.ArcConnectedSpace X) ∨ (Subsingleton X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ArcConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule546 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies546 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause546 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule547 (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrov_of_countable_baire_openOrbits
private theorem clause547 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h2 ↦ Or.inr (@rule547 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies547 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause547 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule548 (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_countable_baire_openOrbits
private theorem clause548 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (R0Space X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h2 ↦ Or.inr (@rule548 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies548 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause548 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule549 (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_abelian_finite
private theorem clause549 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(BaireSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule549 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies549 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause549 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule550 (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [T1Space X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_finiteHomeo_finite
private theorem clause550 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(BaireSpace X) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.FiniteHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule550 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies550 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause550 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule551 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_countable_of_cSpace_of_dSpace
private theorem clause551 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.BSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h2 ↦ Or.inr (@rule551 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies551 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause551 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule552 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_countable_of_cSpace
private theorem clause552 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CSpace X)).elim (fun h1 ↦ Or.inr (@rule552 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies552 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause552 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule553 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CechCompleteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.SmallPropertySets.completelyMetrizable_of_countable_cechComplete
private theorem clause553 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CechCompleteSpace X) ∨ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CechCompleteSpace X)).elim (fun h1 ↦ Or.inr (@rule553 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies553 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause553 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule554 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
private theorem clause554 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(DiscreteTopology X) ∨ (Countable X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr (@rule554 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies554 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause554 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule555 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1
private theorem clause555 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ (TopologyByExample.WeaklyLindelofSpace X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr (@rule555 X t h0)) Or.inl
private theorem satisfies555 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause555 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule556 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T052 _ _ h1 hn inferInstance)
private theorem clause556 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(TopologicalSpace.PseudoMetrizableSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .compact X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.PseudoMetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule556 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies556 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause556 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule557 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1
private theorem clause557 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∨ (SecondCountableTopology X) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteBase X)).elim (fun h1 ↦ Or.inr (@rule557 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies557 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause557 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule558 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SubmetrizableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.cardinal_le_continuum_of_ccc_submetrizable h1
private theorem clause558 (X : Type u) [t : TopologicalSpace X] : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∨ ¬(TopologyByExample.SubmetrizableSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SubmetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule558 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies558 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨57, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause558 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule559 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    PrespectralSpace X :=
    TopologyByExample.CountableCoherentCore.prespectralSpace_of_dSpace
private theorem clause559 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (PrespectralSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h3 ↦ Or.inr (@rule559 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies559 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause559 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule560 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableCoherentCore.locallyCompactSpace_of_dSpace
private theorem clause560 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h3 ↦ Or.inr (@rule560 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies560 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause560 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule561 (X : Type u) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
private theorem clause561 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(CompletelyRegularSpace X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyRegularSpace X)).elim (fun h1 ↦ Or.inr (@rule561 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies561 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause561 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule562 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.CountableScott.soberSpace
private theorem clause562 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ ¬(TopologyByExample.DSpace X) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.DSpace X)).elim (fun h3 ↦ Or.inr (@rule562 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies562 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause562 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule563 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableScott.locallyCompactSpace
private theorem clause563 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h2 ↦ Or.inr (@rule563 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies563 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause563 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule564 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] :
    SecondCountableTopology X :=
    TopologyByExample.CountableScott.secondCountableTopology
private theorem clause564 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CoreCompactSpace X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CoreCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h2 ↦ Or.inr (@rule564 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies564 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause564 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule565 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [CompletelyNormalSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
private theorem clause565 (X : Type u) [t : TopologicalSpace X] : ¬(SecondCountableTopology X) ∨ ¬(CompletelyNormalSpace X) ∨ ¬(TopologyByExample.CountableDimensionalSpace X) ∨ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) :=
  (Classical.em (SecondCountableTopology X)).elim (fun h0 ↦ Or.inr ((Classical.em (CompletelyNormalSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountableDimensionalSpace X)).elim (fun h2 ↦ Or.inr (@rule565 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies565 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause565 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule566 (X : Type u) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.SmallPropertySets.ordinalTopologySpace_of_countable_discrete
private theorem clause566 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(DiscreteTopology X) ∨ (TopologyByExample.OrdinalTopologySpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr (@rule566 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies566 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause566 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule567 (X : Type u) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold_of_countable_discrete
private theorem clause567 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(DiscreteTopology X) ∨ (TopologyByExample.LocalModels.Manifold false X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim (fun h1 ↦ Or.inr (@rule567 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies567 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause567 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule568 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.countableHomeos_of_countableEndomorphisms
private theorem clause568 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr (@rule568 X t h0)) Or.inl
private theorem satisfies568 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause568 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule569 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    Countable X :=
    TopologyByExample.countable_of_countableEndomorphisms
private theorem clause569 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr (@rule569 X t h0)) Or.inl
private theorem satisfies569 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause569 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule570 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T251 _ _ inferInstance hn h2)
private theorem clause570 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule570 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies570 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause570 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule571 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T552 _ _ inferInstance hn h2)
private theorem clause571 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Variable true X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable true X)).elim (fun h1 ↦ Or.inr (@rule571 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies571 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause571 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule572 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T392 _ _ inferInstance hn h2)
private theorem clause572 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Variable false X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Variable false X)).elim (fun h1 ↦ Or.inr (@rule572 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies572 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause572 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule573 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T482 _ _ inferInstance h2 hn)
private theorem clause573 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(NormalSpace X ∧ T2Space X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (NormalSpace X ∧ T2Space X)).elim (fun h1 ↦ Or.inr (@rule573 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies573 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause573 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule574 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(Finite X)) :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_1 _ _ inferInstance h2 hn)
private theorem clause574 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ (Finite X) ∨ (T0Space X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h1 ↦ Or.inr (@rule574 X t h0 h1)))) Or.inl
private theorem satisfies574 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨268, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause574 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule575 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(T0Space X)) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T713 _ _ hn inferInstance h2)
private theorem clause575 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ (T0Space X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim Or.inl (fun h1 ↦ Or.inr (@rule575 X t h0 h1)))) Or.inl
private theorem satisfies575 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause575 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule576 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T714 _ _ hn inferInstance h2)
private theorem clause576 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (CompactSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule576 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies576 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause576 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule577 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T779 _ _ inferInstance hn h2)
private theorem clause577 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.EmbeddableInRealLine X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule577 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies577 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause577 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule578 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T826 _ _ inferInstance hn h2)
private theorem clause578 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.PunctiformSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule578 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies578 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause578 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule579 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T755 _ _ inferInstance h2 hn)
private theorem clause579 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableEndomorphisms X) ∨ ¬(TopologyByExample.LocalModels.Manifold false X) ∨ (TopologyByExample.UltranormalSpace X) :=
  (Classical.em (TopologyByExample.CountableEndomorphisms X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalModels.Manifold false X)).elim (fun h1 ↦ Or.inr (@rule579 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies579 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨60, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause579 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule580 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [TopologicalSpace.MetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T520 _ _ hn h1 inferInstance)
private theorem clause580 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
  (Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h1 ↦ Or.inr (@rule580 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies580 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨61, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause580 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule581 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [T1Space X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1
private theorem clause581 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ ¬(T1Space X) ∨ ¬(TopologyByExample.GDeltaSpace X) ∨ (TopologyByExample.CountableSpread X) :=
  (Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.GDeltaSpace X)).elim (fun h2 ↦ Or.inr (@rule581 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies581 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause581 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule582 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k5_1 _ _ h1 h2 hn)
private theorem clause582 (X : Type u) [t : TopologicalSpace X] : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∨ ¬(TopologyByExample.VanDouwenDSpace (X)) ∨ (LindelofSpace X) :=
  (Classical.em (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.VanDouwenDSpace (X))).elim (fun h1 ↦ Or.inr (@rule582 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies582 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨61, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause582 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule583 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance
private theorem clause583 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(FirstCountableTopology X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr (@rule583 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies583 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause583 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule584 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable
private theorem clause584 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(FirstCountableTopology X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ (LocallyCompactSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h2 ↦ Or.inr (@rule584 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies584 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause584 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule585 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [T1Space X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.countable
private theorem clause585 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(FirstCountableTopology X) ∨ ¬(T1Space X) ∨ (TopologyByExample.Develop.Developable X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (FirstCountableTopology X)).elim (fun h1 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h2 ↦ Or.inr (@rule585 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies585 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause585 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule586 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace
private theorem clause586 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∨ (TopologyByExample.SubmetrizableSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FunctionallyHausdorffSpace X)).elim (fun h1 ↦ Or.inr (@rule586 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies586 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause586 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule587 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [AlexandrovDiscrete X] [R0Space X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0
private theorem clause587 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(AlexandrovDiscrete X) ∨ ¬(R0Space X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (AlexandrovDiscrete X)).elim (fun h1 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h2 ↦ Or.inr (@rule587 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies587 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause587 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule588 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Countable X :=
    TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable
private theorem clause588 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∨ (Countable X) :=
  (Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyManyOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule588 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies588 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause588 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule589 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_of_countableHomeo_openOrbits
private theorem clause589 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
  (Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule589 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies589 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause589 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule590 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TotallyDisconnectedSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_openOrbits_totallyDisconnected
private theorem clause590 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (Finite X) :=
  (Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h2 ↦ Or.inr (@rule590 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies590 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause590 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule591 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.connected_of_countableHomeo_homogeneous_hfpp
private theorem clause591 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (PreconnectedSpace X) :=
  (Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)).elim (fun h2 ↦ Or.inr (@rule591 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies591 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause591 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule592 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T545 _ _ inferInstance hn inferInstance)
private theorem clause592 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ ¬(TopologyByExample.OpenOrbitsSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.OpenOrbitsSpace X)).elim (fun h1 ↦ Or.inr (@rule592 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies592 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause592 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule593 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.HomogeneousSpace X] [TopologicalSpace.MetrizableSpace X] (h4 : ¬(DiscreteTopology X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.SierpinskiRationals.admitsTopologicalGroup_of_countable_homogeneous_metrizable_not_discrete h4
private theorem clause593 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.HomogeneousSpace X) ∨ ¬(TopologicalSpace.MetrizableSpace X) ∨ (DiscreteTopology X) ∨ (TopologyByExample.AdmitsTopologicalGroupStructure X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HomogeneousSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.MetrizableSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim Or.inl (fun h3 ↦ Or.inr (@rule593 X t h0 h1 h2 h3)))) Or.inl)) Or.inl)) Or.inl
private theorem satisfies593 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause593 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule594 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
private theorem clause594 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (Cardinal.mk X < Cardinal.continuum) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule594 X t h0)) Or.inl
private theorem satisfies594 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause594 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule595 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.countableDimensionalSpace_of_countable
private theorem clause595 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.CountableDimensionalSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule595 X t h0)) Or.inl
private theorem satisfies595 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause595 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule596 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
private theorem clause596 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.HasCountableDispersionSet X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule596 X t h0)) Or.inl
private theorem satisfies596 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause596 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule597 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable
private theorem clause597 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.CountableNetwork X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule597 X t h0)) Or.inl
private theorem satisfies597 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause597 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule598 (X : Type u) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_countable
private theorem clause598 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule598 X t h0)) Or.inl
private theorem satisfies598 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause598 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule599 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
private theorem clause599 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule599 X t h0)) Or.inl
private theorem satisfies599 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause599 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule600 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
private theorem clause600 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (LindelofSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule600 X t h0)) Or.inl
private theorem satisfies600 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause600 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule601 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyCountableSpace.of_countable
private theorem clause601 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.LocallyCountableSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule601 X t h0)) Or.inl
private theorem satisfies601 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause601 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule602 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_countable
private theorem clause602 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.CoverGames.Wins .point .one .current X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule602 X t h0)) Or.inl
private theorem satisfies602 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause602 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule603 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)
private theorem clause603 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule603 X t h0)) Or.inl
private theorem satisfies603 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause603 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule604 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
private theorem clause604 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule604 X t h0)) Or.inl
private theorem satisfies604 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause604 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule605 (X : Type u) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_countable
private theorem clause605 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (SigmaCompactSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule605 X t h0)) Or.inl
private theorem satisfies605 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause605 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule606 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.countable_weightAtMostContinuum
private theorem clause606 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr (@rule606 X t h0)) Or.inl
private theorem satisfies606 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause606 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule607 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) :
    Cardinal.mk X = Cardinal.aleph0 :=
    TopologyByExample.cardinalityAleph0_of_countable_not_finite h2
private theorem clause607 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (Finite X) ∨ (Cardinal.mk X = Cardinal.aleph0) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (Finite X)).elim Or.inl (fun h1 ↦ Or.inr (@rule607 X t h0 h1)))) Or.inl
private theorem satisfies607 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause607 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule608 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network
private theorem clause608 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ (TopologyByExample.CountableNetwork X) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr (@rule608 X t h0)) Or.inl
private theorem satisfies608 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause608 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule609 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable
private theorem clause609 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteKNetwork X) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr (@rule609 X t h0)) Or.inl
private theorem satisfies609 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause609 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule610 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T137 _ _ inferInstance hn h2)
private theorem clause610 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule610 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies610 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause610 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule611 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T115 _ _ inferInstance hn h2)
private theorem clause611 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule611 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies611 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause611 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule612 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T789 _ _ inferInstance h2 hn)
private theorem clause612 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule612 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies612 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause612 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule613 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T166 _ _ inferInstance h2 hn)
private theorem clause613 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableKNetwork X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (TopologyByExample.SeparableCompression X) :=
  (Classical.em (TopologyByExample.CountableKNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule613 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies613 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨63, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause613 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule614 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T670 _ _ inferInstance h2 hn)
private theorem clause614 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (SequentialSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule614 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies614 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause614 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule615 (X : Type u) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2
private theorem clause615 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(T2Space X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule615 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies615 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause615 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule616 (X : Type u) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2
private theorem clause616 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(T2Space X) ∨ (ZeroDimensionalSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h2 ↦ Or.inr (@rule616 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies616 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause616 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule617 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.CountableNetwork.hereditarilyLindelof
private theorem clause617 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ (HereditarilyLindelofSpace X) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr (@rule617 X t h0)) Or.inl
private theorem satisfies617 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause617 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule618 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable
private theorem clause618 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr (@rule618 X t h0)) Or.inl
private theorem satisfies618 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause618 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule619 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.of_countable
private theorem clause619 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ (TopologyByExample.SigmaLocallyFiniteNetwork X) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr (@rule619 X t h0)) Or.inl
private theorem satisfies619 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause619 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule620 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T495 _ _ inferInstance hn h2)
private theorem clause620 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ ¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)).elim (fun h1 ↦ Or.inr (@rule620 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies620 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause620 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule621 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)
private theorem clause621 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ ¬(T0Space X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (T0Space X)).elim (fun h1 ↦ Or.inr (@rule621 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies621 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause621 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule622 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [TotallyDisconnectedSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T700 _ _ hn inferInstance inferInstance)
private theorem clause622 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableNetwork X) ∨ ¬(TotallyDisconnectedSpace X) ∨ (Cardinal.mk X ≤ Cardinal.continuum) :=
  (Classical.em (TopologyByExample.CountableNetwork X)).elim (fun h0 ↦ Or.inr ((Classical.em (TotallyDisconnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule622 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies622 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨64, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause622 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule623 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2
private theorem clause623 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ (DiscreteTopology X) ∨ ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim Or.inl (fun h1 ↦ Or.inr (@rule623 X t h0 h1)))) Or.inl
private theorem satisfies623 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause623 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule624 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countable
private theorem clause624 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.PSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule624 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies624 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause624 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule625 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiCharacter X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_2 _ _ inferInstance inferInstance hn)
private theorem clause625 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablePiCharacter X) ∨ ¬(TopologicalSpace.SeparableSpace X) ∨ (TopologyByExample.CountablePiWeight X) :=
  (Classical.em (TopologyByExample.CountablePiCharacter X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologicalSpace.SeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule625 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies625 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨65, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause625 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule626 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiWeight.character
private theorem clause626 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablePiWeight X) ∨ (TopologyByExample.CountablePiCharacter X) :=
  (Classical.em (TopologyByExample.CountablePiWeight X)).elim (fun h0 ↦ Or.inr (@rule626 X t h0)) Or.inl
private theorem satisfies626 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause626 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule627 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable
private theorem clause627 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablePiWeight X) ∨ (TopologicalSpace.SeparableSpace X) :=
  (Classical.em (TopologyByExample.CountablePiWeight X)).elim (fun h0 ↦ Or.inr (@rule627 X t h0)) Or.inl
private theorem satisfies627 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause627 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule628 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T576 _ _ inferInstance h2 hn)
private theorem clause628 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablePiWeight X) ∨ ¬(TopologyByExample.CompactTests.KOmega true X) ∨ (TopologyByExample.WeightAtMostContinuum X) :=
  (Classical.em (TopologyByExample.CountablePiWeight X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.CompactTests.KOmega true X)).elim (fun h1 ↦ Or.inr (@rule628 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies628 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨66, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause628 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule629 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_countable
private theorem clause629 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(R0Space X) ∨ (TopologyByExample.GDeltaSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (R0Space X)).elim (fun h1 ↦ Or.inr (@rule629 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies629 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause629 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule630 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] :
    SequentialSpace X :=
    TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott
private theorem clause630 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.ScottTopologySpace X) ∨ (SequentialSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ScottTopologySpace X)).elim (fun h1 ↦ Or.inr (@rule630 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies630 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause630 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule631 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.DyadicSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T394 _ _ inferInstance inferInstance hn)
private theorem clause631 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.DyadicSpace X) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.DyadicSpace X)).elim (fun h1 ↦ Or.inr (@rule631 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies631 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause631 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule632 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T594 _ _ inferInstance hn inferInstance)
private theorem clause632 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h1 ↦ Or.inr (@rule632 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies632 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause632 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule633 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T611 _ _ inferInstance inferInstance hn)
private theorem clause633 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.FinitelyGeneratedHomologySpace X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .history X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.FinitelyGeneratedHomologySpace X)).elim (fun h1 ↦ Or.inr (@rule633 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies633 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause633 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule634 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [FrechetUrysohnSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T059 _ _ inferInstance inferInstance hn)
private theorem clause634 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(FrechetUrysohnSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h1 ↦ Or.inr (@rule634 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies634 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause634 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule635 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [FrechetUrysohnSpace X] :
    TopologyByExample.ScatteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T249 _ _ inferInstance inferInstance hn)
private theorem clause635 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(FrechetUrysohnSpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (FrechetUrysohnSpace X)).elim (fun h1 ↦ Or.inr (@rule635 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies635 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause635 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule636 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T149 _ _ inferInstance inferInstance hn)
private theorem clause636 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule636 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies636 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause636 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule637 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T716 _ _ inferInstance inferInstance hn)
private theorem clause637 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (LindelofSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule637 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies637 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause637 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule638 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.ScatteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T301 _ _ inferInstance inferInstance hn)
private theorem clause638 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.HereditarilySeparableSpace X) ∨ (TopologyByExample.ScatteredSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HereditarilySeparableSpace X)).elim (fun h1 ↦ Or.inr (@rule638 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies638 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause638 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule639 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)
private theorem clause639 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr (@rule639 X t h0)) Or.inl
private theorem satisfies639 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause639 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule640 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_countableSetsClosed
private theorem clause640 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.StronglyKCSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr (@rule640 X t h0)) Or.inl
private theorem satisfies640 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause640 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule641 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T424 _ _ inferInstance hn inferInstance)
private theorem clause641 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule641 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies641 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause641 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule642 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T689 _ _ inferInstance hn inferInstance)
private theorem clause642 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.LocalContractible (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule642 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies642 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause642 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule643 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T583 _ _ inferInstance hn inferInstance)
private theorem clause643 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(LocallyPathConnectedSpace X) ∨ (TopologyByExample.EmbeddedArcs.Local X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (LocallyPathConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule643 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies643 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause643 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule644 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T220 _ _ inferInstance h2 hn)
private theorem clause644 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ (DiscreteTopology X) ∨ ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim Or.inl (fun h1 ↦ Or.inr (@rule644 X t h0 h1)))) Or.inl
private theorem satisfies644 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause644 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule645 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T697 _ _ inferInstance h2 hn)
private theorem clause645 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ (TopologyByExample.HasClosedPoint X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.HasClosedPoint X)).elim Or.inl (fun h1 ↦ Or.inr (@rule645 X t h0 h1)))) Or.inl
private theorem satisfies645 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause645 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule646 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T831 _ _ inferInstance inferInstance hn)
private theorem clause646 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.ProximalSpace X) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.ProximalSpace X)).elim (fun h1 ↦ Or.inr (@rule646 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies646 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause646 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule647 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T630 _ _ inferInstance hn inferInstance)
private theorem clause647 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule647 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies647 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause647 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule648 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T389 _ _ inferInstance hn inferInstance)
private theorem clause648 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule648 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies648 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause648 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule649 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T315 _ _ inferInstance inferInstance hn)
private theorem clause649 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.RationallyAcyclicSpace X) ∨ (TopologyByExample.StronglyConnectedSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.RationallyAcyclicSpace X)).elim (fun h1 ↦ Or.inr (@rule649 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies649 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause649 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule650 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SequentialSpace X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T409 _ _ inferInstance inferInstance hn)
private theorem clause650 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SequentialSpace X) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SequentialSpace X)).elim (fun h1 ↦ Or.inr (@rule650 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies650 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause650 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule651 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance)
private theorem clause651 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule651 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies651 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause651 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule652 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T488 _ _ inferInstance hn inferInstance)
private theorem clause652 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule652 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies652 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause652 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule653 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T582 _ _ inferInstance hn inferInstance)
private theorem clause653 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SeqCompactSpace X) ∨ (NormalSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule653 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies653 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause653 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule654 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T783 _ _ inferInstance hn inferInstance)
private theorem clause654 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SeqCompactSpace X) ∨ (TopologyByExample.CoverGames.CountableSubcover .omega X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SeqCompactSpace X)).elim (fun h1 ↦ Or.inr (@rule654 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies654 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause654 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule655 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T549 _ _ inferInstance hn inferInstance)
private theorem clause655 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.AdmitsHSpaceStructure X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule655 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies655 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause655 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule656 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T404 _ _ inferInstance hn inferInstance)
private theorem clause656 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SimplyConnectedSpace X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule656 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies656 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause656 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule657 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T436 _ _ inferInstance hn inferInstance)
private theorem clause657 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SimplyConnectedSpace X) ∨ ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule657 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies657 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause657 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule658 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T568 _ _ inferInstance hn inferInstance)
private theorem clause658 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(SimplyConnectedSpace X) ∨ (¬ IsMeagre (Set.univ : Set X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule658 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies658 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause658 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule659 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T145 _ _ inferInstance hn h2)
private theorem clause659 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(IsEmpty X ∨ SimplyConnectedSpace X) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X ∨ SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule659 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies659 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause659 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule660 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : IsEmpty X ∨ SimplyConnectedSpace X) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T519 _ _ hn inferInstance h2)
private theorem clause660 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(IsEmpty X ∨ SimplyConnectedSpace X) ∨ ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (IsEmpty X ∨ SimplyConnectedSpace X)).elim (fun h1 ↦ Or.inr (@rule660 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies660 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) (clause660 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule661 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T455 _ _ hn inferInstance h2)
private theorem clause661 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CoverGames.Wins .point .fin .two X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule661 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies661 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause661 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule662 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T530 _ _ hn inferInstance h2)
private theorem clause662 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule662 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies662 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause662 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule663 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T563 _ _ inferInstance hn h2)
private theorem clause663 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.CountablyTightSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule663 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies663 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause663 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule664 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T609 _ _ inferInstance hn h2)
private theorem clause664 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.DoorSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule664 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies664 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause664 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule665 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T403 _ _ inferInstance hn h2)
private theorem clause665 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.FiniteHomeomorphismGroup X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule665 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies665 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause665 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule666 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T833 _ _ inferInstance hn h2)
private theorem clause666 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (Finite (TopologicalSpace.Opens X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule666 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies666 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause666 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule667 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T058 _ _ inferInstance hn h2)
private theorem clause667 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.LocalHomotopy.LCOne (X)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule667 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies667 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause667 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule668 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T575 _ _ inferInstance hn h2)
private theorem clause668 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule668 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies668 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause668 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule669 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T553 _ _ inferInstance hn h2)
private theorem clause669 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.SoberSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule669 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies669 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause669 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule670 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T836 _ _ inferInstance hn h2)
private theorem clause670 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.WSpace X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule670 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies670 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause670 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule671 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T832 _ _ inferInstance h2 hn)
private theorem clause671 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSetsClosed X) ∨ ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) ∨ (TopologyByExample.RadialMore.WellBased X) :=
  (Classical.em (TopologyByExample.CountableSetsClosed X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocalHomotopy.WeakContractible (X))).elim (fun h1 ↦ Or.inr (@rule671 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies671 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨67, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause671 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule672 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.SoberSpace X] [LocallyCompactSpace X] [TopologyByExample.CoherentSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.countable_sober_locallyCompact_coherent_secondCountable
private theorem clause672 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.SoberSpace X) ∨ ¬(LocallyCompactSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ (SecondCountableTopology X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SoberSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (LocallyCompactSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h3 ↦ Or.inr (@rule672 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies672 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause672 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule673 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread
private theorem clause673 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSpread X) ∨ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  (Classical.em (TopologyByExample.CountableSpread X)).elim (fun h0 ↦ Or.inr (@rule673 X t h0)) Or.inl
private theorem satisfies673 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause673 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule674 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_countableSpread
private theorem clause674 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSpread X) ∨ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  (Classical.em (TopologyByExample.CountableSpread X)).elim (fun h0 ↦ Or.inr (@rule674 X t h0)) Or.inl
private theorem satisfies674 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) (clause674 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule675 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_locallyCountable_hereditarilySeparable
private theorem clause675 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSpread X) ∨ ¬(TopologyByExample.LocallyCountableSpace X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.CountableSpread X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.LocallyCountableSpace X)).elim (fun h1 ↦ Or.inr (@rule675 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies675 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨68, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause675 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule676 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable
private theorem clause676 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountableSpread X) ∨ ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) ∨ (TopologyByExample.HereditarilySeparableSpace X) :=
  (Classical.em (TopologyByExample.CountableSpread X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.SigmaLocallyFiniteNetwork X)).elim (fun h1 ↦ Or.inr (@rule676 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies676 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨68, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause676 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule677 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [BaireSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    T2Space X :=
    TopologyByExample.CountableCoherentCore.t2Space_of_baire
private theorem clause677 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.CoherentSpace X) ∨ ¬(PrespectralSpace X) ∨ (T2Space X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CoherentSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (PrespectralSpace X)).elim (fun h4 ↦ Or.inr (@rule677 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies677 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause677 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule678 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_countable
private theorem clause678 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ (IsGδ (Set.diagonal X)) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule678 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies678 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause678 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule679 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_countable_of_t1Space
private theorem clause679 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ (TopologyByExample.MetacompactSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule679 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies679 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause679 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule680 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
private theorem clause680 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr (@rule680 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies680 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause680 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule681 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [TopologicalSpace.NoetherianSpace X] [BaireSpace X] :
    Finite X :=
    TopologyByExample.finite_of_countable_of_t1_of_noetherian_of_baire
private theorem clause681 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ ¬(TopologicalSpace.NoetherianSpace X) ∨ ¬(BaireSpace X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologicalSpace.NoetherianSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h3 ↦ Or.inr (@rule681 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies681 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause681 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule682 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_countable
private theorem clause682 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ ¬(NormalSpace X) ∨ (PerfectlyNormalSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (NormalSpace X)).elim (fun h2 ↦ Or.inr (@rule682 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies682 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause682 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule683 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3
private theorem clause683 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T1Space X) ∨ ¬(¬ IsMeagre (Set.univ : Set X)) ∨ (TopologyByExample.HasIsolatedPoint X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T1Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (¬ IsMeagre (Set.univ : Set X))).elim (fun h2 ↦ Or.inr (@rule683 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies683 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause683 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule684 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_countableHomeo_finite
private theorem clause684 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule684 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies684 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause684 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule685 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [SequentialSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_sequential_torsion_finite
private theorem clause685 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T2Space X) ∨ ¬(BaireSpace X) ∨ ¬(SequentialSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (BaireSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (SequentialSpace X)).elim (fun h3 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h4 ↦ Or.inr (@rule685 X t h0 h1 h2 h3 h4)) Or.inl)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies685 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) h)) (clause685 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule686 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.TorontoSpace X) :=
    TopologyByExample.SmallPropertySets.not_torontoSpace_of_countable_t2_not_discrete h3
private theorem clause686 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T2Space X) ∨ (DiscreteTopology X) ∨ ¬(TopologyByExample.TorontoSpace X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (DiscreteTopology X)).elim Or.inl (fun h2 ↦ Or.inr (@rule686 X t h0 h1 h2)))) Or.inl)) Or.inl
private theorem satisfies686 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨273, of_decide_eq_true rfl⟩, false)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_true (P := proposition X) (Or.imp_right (Satisfies.singleton_false (P := proposition X)) h)) h)) (clause686 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule687 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countable_slh_countableHomeo X
private theorem clause687 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.CountableHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.CountableHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule687 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies687 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause687 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule688 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countable_slh_torsion X
private theorem clause688 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(T2Space X) ∨ ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∨ ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∨ (Finite X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (T2Space X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.StronglyLocallyHomogeneousSpace X)).elim (fun h2 ↦ Or.inr ((Classical.em (TopologyByExample.TorsionHomeomorphismGroup X)).elim (fun h3 ↦ Or.inr (@rule688 X t h0 h1 h2 h3)) Or.inl)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies688 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) h)) (clause688 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule689 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyTightSpace X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countablyTightSpace
private theorem clause689 (X : Type u) [t : TopologicalSpace X] : ¬(TopologyByExample.CountablyTightSpace X) ∨ ¬(TopologyByExample.PSpace X) ∨ (AlexandrovDiscrete X) :=
  (Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr (@rule689 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies689 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨69, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause689 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule690 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discrete_of_countablyTight
private theorem clause690 (X : Type u) [t : TopologicalSpace X] : ¬(T1Space X) ∨ ¬(TopologyByExample.PSpace X) ∨ ¬(TopologyByExample.CountablyTightSpace X) ∨ (DiscreteTopology X) :=
  (Classical.em (T1Space X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.PSpace X)).elim (fun h1 ↦ Or.inr ((Classical.em (TopologyByExample.CountablyTightSpace X)).elim (fun h2 ↦ Or.inr (@rule690 X t h0 h1 h2)) Or.inl)) Or.inl)) Or.inl
private theorem satisfies690 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) h)) (clause690 X))
-- Retain the uniform rule signature, including topology instances for cardinality rules.
@[nolint unusedArguments]
private theorem rule691 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.countable_uniquelyHomogeneous_countableHomeo
private theorem clause691 (X : Type u) [t : TopologicalSpace X] : ¬(Countable X) ∨ ¬(TopologyByExample.UniquelyHomogeneousSpace X) ∨ (TopologyByExample.CountableHomeomorphismGroup X) :=
  (Classical.em (Countable X)).elim (fun h0 ↦ Or.inr ((Classical.em (TopologyByExample.UniquelyHomogeneousSpace X)).elim (fun h1 ↦ Or.inr (@rule691 X t h0 h1)) Or.inl)) Or.inl
private theorem satisfies691 (X : Type u) [TopologicalSpace X] : Satisfies [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] (topologyRow X) :=
  Satisfies.cons_false (P := proposition X) (Or.imp_right (fun h ↦ Satisfies.cons_false (P := proposition X) (Or.imp_right (Satisfies.singleton_true (P := proposition X)) h)) (clause691 X))
private theorem chunk0 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 346 ≤ i.val) (hhi : i.val < 474) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 410 then if h1 : i.val < 378 then if h2 : i.val < 362 then if h3 : i.val < 354 then if h4 : i.val < 350 then if h5 : i.val < 348 then if h6 : i.val < 347 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨346, of_decide_eq_true rfl⟩).symm (satisfies346 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨347, of_decide_eq_true rfl⟩).symm (satisfies347 X) else if h6 : i.val < 349 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨348, of_decide_eq_true rfl⟩).symm (satisfies348 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨349, of_decide_eq_true rfl⟩).symm (satisfies349 X) else if h5 : i.val < 352 then if h6 : i.val < 351 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨350, of_decide_eq_true rfl⟩).symm (satisfies350 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨351, of_decide_eq_true rfl⟩).symm (satisfies351 X) else if h6 : i.val < 353 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨352, of_decide_eq_true rfl⟩).symm (satisfies352 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨353, of_decide_eq_true rfl⟩).symm (satisfies353 X) else if h4 : i.val < 358 then if h5 : i.val < 356 then if h6 : i.val < 355 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨354, of_decide_eq_true rfl⟩).symm (satisfies354 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨355, of_decide_eq_true rfl⟩).symm (satisfies355 X) else if h6 : i.val < 357 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨356, of_decide_eq_true rfl⟩).symm (satisfies356 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨357, of_decide_eq_true rfl⟩).symm (satisfies357 X) else if h5 : i.val < 360 then if h6 : i.val < 359 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨358, of_decide_eq_true rfl⟩).symm (satisfies358 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨359, of_decide_eq_true rfl⟩).symm (satisfies359 X) else if h6 : i.val < 361 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨360, of_decide_eq_true rfl⟩).symm (satisfies360 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨361, of_decide_eq_true rfl⟩).symm (satisfies361 X) else if h3 : i.val < 370 then if h4 : i.val < 366 then if h5 : i.val < 364 then if h6 : i.val < 363 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨362, of_decide_eq_true rfl⟩).symm (satisfies362 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨363, of_decide_eq_true rfl⟩).symm (satisfies363 X) else if h6 : i.val < 365 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨364, of_decide_eq_true rfl⟩).symm (satisfies364 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨365, of_decide_eq_true rfl⟩).symm (satisfies365 X) else if h5 : i.val < 368 then if h6 : i.val < 367 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨366, of_decide_eq_true rfl⟩).symm (satisfies366 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨367, of_decide_eq_true rfl⟩).symm (satisfies367 X) else if h6 : i.val < 369 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨368, of_decide_eq_true rfl⟩).symm (satisfies368 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨369, of_decide_eq_true rfl⟩).symm (satisfies369 X) else if h4 : i.val < 374 then if h5 : i.val < 372 then if h6 : i.val < 371 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨370, of_decide_eq_true rfl⟩).symm (satisfies370 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨371, of_decide_eq_true rfl⟩).symm (satisfies371 X) else if h6 : i.val < 373 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨372, of_decide_eq_true rfl⟩).symm (satisfies372 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨373, of_decide_eq_true rfl⟩).symm (satisfies373 X) else if h5 : i.val < 376 then if h6 : i.val < 375 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨374, of_decide_eq_true rfl⟩).symm (satisfies374 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨375, of_decide_eq_true rfl⟩).symm (satisfies375 X) else if h6 : i.val < 377 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨376, of_decide_eq_true rfl⟩).symm (satisfies376 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨377, of_decide_eq_true rfl⟩).symm (satisfies377 X) else if h2 : i.val < 394 then if h3 : i.val < 386 then if h4 : i.val < 382 then if h5 : i.val < 380 then if h6 : i.val < 379 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨378, of_decide_eq_true rfl⟩).symm (satisfies378 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨379, of_decide_eq_true rfl⟩).symm (satisfies379 X) else if h6 : i.val < 381 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨380, of_decide_eq_true rfl⟩).symm (satisfies380 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨381, of_decide_eq_true rfl⟩).symm (satisfies381 X) else if h5 : i.val < 384 then if h6 : i.val < 383 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨382, of_decide_eq_true rfl⟩).symm (satisfies382 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨383, of_decide_eq_true rfl⟩).symm (satisfies383 X) else if h6 : i.val < 385 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨384, of_decide_eq_true rfl⟩).symm (satisfies384 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨385, of_decide_eq_true rfl⟩).symm (satisfies385 X) else if h4 : i.val < 390 then if h5 : i.val < 388 then if h6 : i.val < 387 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨386, of_decide_eq_true rfl⟩).symm (satisfies386 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨387, of_decide_eq_true rfl⟩).symm (satisfies387 X) else if h6 : i.val < 389 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨388, of_decide_eq_true rfl⟩).symm (satisfies388 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨389, of_decide_eq_true rfl⟩).symm (satisfies389 X) else if h5 : i.val < 392 then if h6 : i.val < 391 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨390, of_decide_eq_true rfl⟩).symm (satisfies390 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨391, of_decide_eq_true rfl⟩).symm (satisfies391 X) else if h6 : i.val < 393 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨392, of_decide_eq_true rfl⟩).symm (satisfies392 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨393, of_decide_eq_true rfl⟩).symm (satisfies393 X) else if h3 : i.val < 402 then if h4 : i.val < 398 then if h5 : i.val < 396 then if h6 : i.val < 395 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨394, of_decide_eq_true rfl⟩).symm (satisfies394 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨395, of_decide_eq_true rfl⟩).symm (satisfies395 X) else if h6 : i.val < 397 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨396, of_decide_eq_true rfl⟩).symm (satisfies396 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨397, of_decide_eq_true rfl⟩).symm (satisfies397 X) else if h5 : i.val < 400 then if h6 : i.val < 399 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨398, of_decide_eq_true rfl⟩).symm (satisfies398 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨399, of_decide_eq_true rfl⟩).symm (satisfies399 X) else if h6 : i.val < 401 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨400, of_decide_eq_true rfl⟩).symm (satisfies400 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨401, of_decide_eq_true rfl⟩).symm (satisfies401 X) else if h4 : i.val < 406 then if h5 : i.val < 404 then if h6 : i.val < 403 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨402, of_decide_eq_true rfl⟩).symm (satisfies402 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨403, of_decide_eq_true rfl⟩).symm (satisfies403 X) else if h6 : i.val < 405 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨404, of_decide_eq_true rfl⟩).symm (satisfies404 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨405, of_decide_eq_true rfl⟩).symm (satisfies405 X) else if h5 : i.val < 408 then if h6 : i.val < 407 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨406, of_decide_eq_true rfl⟩).symm (satisfies406 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨407, of_decide_eq_true rfl⟩).symm (satisfies407 X) else if h6 : i.val < 409 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨408, of_decide_eq_true rfl⟩).symm (satisfies408 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨409, of_decide_eq_true rfl⟩).symm (satisfies409 X) else if h1 : i.val < 442 then if h2 : i.val < 426 then if h3 : i.val < 418 then if h4 : i.val < 414 then if h5 : i.val < 412 then if h6 : i.val < 411 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨410, of_decide_eq_true rfl⟩).symm (satisfies410 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨411, of_decide_eq_true rfl⟩).symm (satisfies411 X) else if h6 : i.val < 413 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨412, of_decide_eq_true rfl⟩).symm (satisfies412 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨413, of_decide_eq_true rfl⟩).symm (satisfies413 X) else if h5 : i.val < 416 then if h6 : i.val < 415 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨414, of_decide_eq_true rfl⟩).symm (satisfies414 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨415, of_decide_eq_true rfl⟩).symm (satisfies415 X) else if h6 : i.val < 417 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨416, of_decide_eq_true rfl⟩).symm (satisfies416 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨417, of_decide_eq_true rfl⟩).symm (satisfies417 X) else if h4 : i.val < 422 then if h5 : i.val < 420 then if h6 : i.val < 419 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨418, of_decide_eq_true rfl⟩).symm (satisfies418 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨419, of_decide_eq_true rfl⟩).symm (satisfies419 X) else if h6 : i.val < 421 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨420, of_decide_eq_true rfl⟩).symm (satisfies420 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨421, of_decide_eq_true rfl⟩).symm (satisfies421 X) else if h5 : i.val < 424 then if h6 : i.val < 423 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨422, of_decide_eq_true rfl⟩).symm (satisfies422 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨423, of_decide_eq_true rfl⟩).symm (satisfies423 X) else if h6 : i.val < 425 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨424, of_decide_eq_true rfl⟩).symm (satisfies424 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨425, of_decide_eq_true rfl⟩).symm (satisfies425 X) else if h3 : i.val < 434 then if h4 : i.val < 430 then if h5 : i.val < 428 then if h6 : i.val < 427 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨426, of_decide_eq_true rfl⟩).symm (satisfies426 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨427, of_decide_eq_true rfl⟩).symm (satisfies427 X) else if h6 : i.val < 429 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨428, of_decide_eq_true rfl⟩).symm (satisfies428 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨429, of_decide_eq_true rfl⟩).symm (satisfies429 X) else if h5 : i.val < 432 then if h6 : i.val < 431 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨430, of_decide_eq_true rfl⟩).symm (satisfies430 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨431, of_decide_eq_true rfl⟩).symm (satisfies431 X) else if h6 : i.val < 433 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨432, of_decide_eq_true rfl⟩).symm (satisfies432 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨433, of_decide_eq_true rfl⟩).symm (satisfies433 X) else if h4 : i.val < 438 then if h5 : i.val < 436 then if h6 : i.val < 435 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨434, of_decide_eq_true rfl⟩).symm (satisfies434 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨435, of_decide_eq_true rfl⟩).symm (satisfies435 X) else if h6 : i.val < 437 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨436, of_decide_eq_true rfl⟩).symm (satisfies436 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨437, of_decide_eq_true rfl⟩).symm (satisfies437 X) else if h5 : i.val < 440 then if h6 : i.val < 439 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨438, of_decide_eq_true rfl⟩).symm (satisfies438 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨439, of_decide_eq_true rfl⟩).symm (satisfies439 X) else if h6 : i.val < 441 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨440, of_decide_eq_true rfl⟩).symm (satisfies440 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨441, of_decide_eq_true rfl⟩).symm (satisfies441 X) else if h2 : i.val < 458 then if h3 : i.val < 450 then if h4 : i.val < 446 then if h5 : i.val < 444 then if h6 : i.val < 443 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨442, of_decide_eq_true rfl⟩).symm (satisfies442 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨443, of_decide_eq_true rfl⟩).symm (satisfies443 X) else if h6 : i.val < 445 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨444, of_decide_eq_true rfl⟩).symm (satisfies444 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨445, of_decide_eq_true rfl⟩).symm (satisfies445 X) else if h5 : i.val < 448 then if h6 : i.val < 447 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨446, of_decide_eq_true rfl⟩).symm (satisfies446 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨447, of_decide_eq_true rfl⟩).symm (satisfies447 X) else if h6 : i.val < 449 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨448, of_decide_eq_true rfl⟩).symm (satisfies448 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨449, of_decide_eq_true rfl⟩).symm (satisfies449 X) else if h4 : i.val < 454 then if h5 : i.val < 452 then if h6 : i.val < 451 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨450, of_decide_eq_true rfl⟩).symm (satisfies450 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨451, of_decide_eq_true rfl⟩).symm (satisfies451 X) else if h6 : i.val < 453 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨452, of_decide_eq_true rfl⟩).symm (satisfies452 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨453, of_decide_eq_true rfl⟩).symm (satisfies453 X) else if h5 : i.val < 456 then if h6 : i.val < 455 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨454, of_decide_eq_true rfl⟩).symm (satisfies454 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨455, of_decide_eq_true rfl⟩).symm (satisfies455 X) else if h6 : i.val < 457 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨456, of_decide_eq_true rfl⟩).symm (satisfies456 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨457, of_decide_eq_true rfl⟩).symm (satisfies457 X) else if h3 : i.val < 466 then if h4 : i.val < 462 then if h5 : i.val < 460 then if h6 : i.val < 459 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨458, of_decide_eq_true rfl⟩).symm (satisfies458 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨459, of_decide_eq_true rfl⟩).symm (satisfies459 X) else if h6 : i.val < 461 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨460, of_decide_eq_true rfl⟩).symm (satisfies460 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨461, of_decide_eq_true rfl⟩).symm (satisfies461 X) else if h5 : i.val < 464 then if h6 : i.val < 463 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨462, of_decide_eq_true rfl⟩).symm (satisfies462 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨463, of_decide_eq_true rfl⟩).symm (satisfies463 X) else if h6 : i.val < 465 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨464, of_decide_eq_true rfl⟩).symm (satisfies464 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨465, of_decide_eq_true rfl⟩).symm (satisfies465 X) else if h4 : i.val < 470 then if h5 : i.val < 468 then if h6 : i.val < 467 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨466, of_decide_eq_true rfl⟩).symm (satisfies466 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨467, of_decide_eq_true rfl⟩).symm (satisfies467 X) else if h6 : i.val < 469 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨468, of_decide_eq_true rfl⟩).symm (satisfies468 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨469, of_decide_eq_true rfl⟩).symm (satisfies469 X) else if h5 : i.val < 472 then if h6 : i.val < 471 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨470, of_decide_eq_true rfl⟩).symm (satisfies470 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨471, of_decide_eq_true rfl⟩).symm (satisfies471 X) else if h6 : i.val < 473 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨472, of_decide_eq_true rfl⟩).symm (satisfies472 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨473, of_decide_eq_true rfl⟩).symm (satisfies473 X)
private theorem chunk1 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 474 ≤ i.val) (hhi : i.val < 602) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 538 then if h1 : i.val < 506 then if h2 : i.val < 490 then if h3 : i.val < 482 then if h4 : i.val < 478 then if h5 : i.val < 476 then if h6 : i.val < 475 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) hlo) : i = ⟨474, of_decide_eq_true rfl⟩).symm (satisfies474 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨475, of_decide_eq_true rfl⟩).symm (satisfies475 X) else if h6 : i.val < 477 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨476, of_decide_eq_true rfl⟩).symm (satisfies476 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨477, of_decide_eq_true rfl⟩).symm (satisfies477 X) else if h5 : i.val < 480 then if h6 : i.val < 479 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨478, of_decide_eq_true rfl⟩).symm (satisfies478 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨479, of_decide_eq_true rfl⟩).symm (satisfies479 X) else if h6 : i.val < 481 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨480, of_decide_eq_true rfl⟩).symm (satisfies480 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨481, of_decide_eq_true rfl⟩).symm (satisfies481 X) else if h4 : i.val < 486 then if h5 : i.val < 484 then if h6 : i.val < 483 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨482, of_decide_eq_true rfl⟩).symm (satisfies482 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨483, of_decide_eq_true rfl⟩).symm (satisfies483 X) else if h6 : i.val < 485 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨484, of_decide_eq_true rfl⟩).symm (satisfies484 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨485, of_decide_eq_true rfl⟩).symm (satisfies485 X) else if h5 : i.val < 488 then if h6 : i.val < 487 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨486, of_decide_eq_true rfl⟩).symm (satisfies486 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨487, of_decide_eq_true rfl⟩).symm (satisfies487 X) else if h6 : i.val < 489 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨488, of_decide_eq_true rfl⟩).symm (satisfies488 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨489, of_decide_eq_true rfl⟩).symm (satisfies489 X) else if h3 : i.val < 498 then if h4 : i.val < 494 then if h5 : i.val < 492 then if h6 : i.val < 491 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨490, of_decide_eq_true rfl⟩).symm (satisfies490 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨491, of_decide_eq_true rfl⟩).symm (satisfies491 X) else if h6 : i.val < 493 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨492, of_decide_eq_true rfl⟩).symm (satisfies492 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨493, of_decide_eq_true rfl⟩).symm (satisfies493 X) else if h5 : i.val < 496 then if h6 : i.val < 495 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨494, of_decide_eq_true rfl⟩).symm (satisfies494 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨495, of_decide_eq_true rfl⟩).symm (satisfies495 X) else if h6 : i.val < 497 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨496, of_decide_eq_true rfl⟩).symm (satisfies496 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨497, of_decide_eq_true rfl⟩).symm (satisfies497 X) else if h4 : i.val < 502 then if h5 : i.val < 500 then if h6 : i.val < 499 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨498, of_decide_eq_true rfl⟩).symm (satisfies498 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨499, of_decide_eq_true rfl⟩).symm (satisfies499 X) else if h6 : i.val < 501 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨500, of_decide_eq_true rfl⟩).symm (satisfies500 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨501, of_decide_eq_true rfl⟩).symm (satisfies501 X) else if h5 : i.val < 504 then if h6 : i.val < 503 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨502, of_decide_eq_true rfl⟩).symm (satisfies502 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨503, of_decide_eq_true rfl⟩).symm (satisfies503 X) else if h6 : i.val < 505 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨504, of_decide_eq_true rfl⟩).symm (satisfies504 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨505, of_decide_eq_true rfl⟩).symm (satisfies505 X) else if h2 : i.val < 522 then if h3 : i.val < 514 then if h4 : i.val < 510 then if h5 : i.val < 508 then if h6 : i.val < 507 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨506, of_decide_eq_true rfl⟩).symm (satisfies506 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨507, of_decide_eq_true rfl⟩).symm (satisfies507 X) else if h6 : i.val < 509 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨508, of_decide_eq_true rfl⟩).symm (satisfies508 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨509, of_decide_eq_true rfl⟩).symm (satisfies509 X) else if h5 : i.val < 512 then if h6 : i.val < 511 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨510, of_decide_eq_true rfl⟩).symm (satisfies510 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨511, of_decide_eq_true rfl⟩).symm (satisfies511 X) else if h6 : i.val < 513 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨512, of_decide_eq_true rfl⟩).symm (satisfies512 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨513, of_decide_eq_true rfl⟩).symm (satisfies513 X) else if h4 : i.val < 518 then if h5 : i.val < 516 then if h6 : i.val < 515 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨514, of_decide_eq_true rfl⟩).symm (satisfies514 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨515, of_decide_eq_true rfl⟩).symm (satisfies515 X) else if h6 : i.val < 517 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨516, of_decide_eq_true rfl⟩).symm (satisfies516 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨517, of_decide_eq_true rfl⟩).symm (satisfies517 X) else if h5 : i.val < 520 then if h6 : i.val < 519 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨518, of_decide_eq_true rfl⟩).symm (satisfies518 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨519, of_decide_eq_true rfl⟩).symm (satisfies519 X) else if h6 : i.val < 521 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨520, of_decide_eq_true rfl⟩).symm (satisfies520 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨521, of_decide_eq_true rfl⟩).symm (satisfies521 X) else if h3 : i.val < 530 then if h4 : i.val < 526 then if h5 : i.val < 524 then if h6 : i.val < 523 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨522, of_decide_eq_true rfl⟩).symm (satisfies522 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨523, of_decide_eq_true rfl⟩).symm (satisfies523 X) else if h6 : i.val < 525 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨524, of_decide_eq_true rfl⟩).symm (satisfies524 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨525, of_decide_eq_true rfl⟩).symm (satisfies525 X) else if h5 : i.val < 528 then if h6 : i.val < 527 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨526, of_decide_eq_true rfl⟩).symm (satisfies526 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨527, of_decide_eq_true rfl⟩).symm (satisfies527 X) else if h6 : i.val < 529 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨528, of_decide_eq_true rfl⟩).symm (satisfies528 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨529, of_decide_eq_true rfl⟩).symm (satisfies529 X) else if h4 : i.val < 534 then if h5 : i.val < 532 then if h6 : i.val < 531 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨530, of_decide_eq_true rfl⟩).symm (satisfies530 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨531, of_decide_eq_true rfl⟩).symm (satisfies531 X) else if h6 : i.val < 533 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨532, of_decide_eq_true rfl⟩).symm (satisfies532 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨533, of_decide_eq_true rfl⟩).symm (satisfies533 X) else if h5 : i.val < 536 then if h6 : i.val < 535 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨534, of_decide_eq_true rfl⟩).symm (satisfies534 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨535, of_decide_eq_true rfl⟩).symm (satisfies535 X) else if h6 : i.val < 537 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨536, of_decide_eq_true rfl⟩).symm (satisfies536 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨537, of_decide_eq_true rfl⟩).symm (satisfies537 X) else if h1 : i.val < 570 then if h2 : i.val < 554 then if h3 : i.val < 546 then if h4 : i.val < 542 then if h5 : i.val < 540 then if h6 : i.val < 539 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h0)) : i = ⟨538, of_decide_eq_true rfl⟩).symm (satisfies538 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨539, of_decide_eq_true rfl⟩).symm (satisfies539 X) else if h6 : i.val < 541 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨540, of_decide_eq_true rfl⟩).symm (satisfies540 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨541, of_decide_eq_true rfl⟩).symm (satisfies541 X) else if h5 : i.val < 544 then if h6 : i.val < 543 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨542, of_decide_eq_true rfl⟩).symm (satisfies542 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨543, of_decide_eq_true rfl⟩).symm (satisfies543 X) else if h6 : i.val < 545 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨544, of_decide_eq_true rfl⟩).symm (satisfies544 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨545, of_decide_eq_true rfl⟩).symm (satisfies545 X) else if h4 : i.val < 550 then if h5 : i.val < 548 then if h6 : i.val < 547 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨546, of_decide_eq_true rfl⟩).symm (satisfies546 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨547, of_decide_eq_true rfl⟩).symm (satisfies547 X) else if h6 : i.val < 549 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨548, of_decide_eq_true rfl⟩).symm (satisfies548 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨549, of_decide_eq_true rfl⟩).symm (satisfies549 X) else if h5 : i.val < 552 then if h6 : i.val < 551 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨550, of_decide_eq_true rfl⟩).symm (satisfies550 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨551, of_decide_eq_true rfl⟩).symm (satisfies551 X) else if h6 : i.val < 553 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨552, of_decide_eq_true rfl⟩).symm (satisfies552 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨553, of_decide_eq_true rfl⟩).symm (satisfies553 X) else if h3 : i.val < 562 then if h4 : i.val < 558 then if h5 : i.val < 556 then if h6 : i.val < 555 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨554, of_decide_eq_true rfl⟩).symm (satisfies554 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨555, of_decide_eq_true rfl⟩).symm (satisfies555 X) else if h6 : i.val < 557 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨556, of_decide_eq_true rfl⟩).symm (satisfies556 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨557, of_decide_eq_true rfl⟩).symm (satisfies557 X) else if h5 : i.val < 560 then if h6 : i.val < 559 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨558, of_decide_eq_true rfl⟩).symm (satisfies558 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨559, of_decide_eq_true rfl⟩).symm (satisfies559 X) else if h6 : i.val < 561 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨560, of_decide_eq_true rfl⟩).symm (satisfies560 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨561, of_decide_eq_true rfl⟩).symm (satisfies561 X) else if h4 : i.val < 566 then if h5 : i.val < 564 then if h6 : i.val < 563 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨562, of_decide_eq_true rfl⟩).symm (satisfies562 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨563, of_decide_eq_true rfl⟩).symm (satisfies563 X) else if h6 : i.val < 565 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨564, of_decide_eq_true rfl⟩).symm (satisfies564 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨565, of_decide_eq_true rfl⟩).symm (satisfies565 X) else if h5 : i.val < 568 then if h6 : i.val < 567 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨566, of_decide_eq_true rfl⟩).symm (satisfies566 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨567, of_decide_eq_true rfl⟩).symm (satisfies567 X) else if h6 : i.val < 569 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨568, of_decide_eq_true rfl⟩).symm (satisfies568 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨569, of_decide_eq_true rfl⟩).symm (satisfies569 X) else if h2 : i.val < 586 then if h3 : i.val < 578 then if h4 : i.val < 574 then if h5 : i.val < 572 then if h6 : i.val < 571 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h1)) : i = ⟨570, of_decide_eq_true rfl⟩).symm (satisfies570 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨571, of_decide_eq_true rfl⟩).symm (satisfies571 X) else if h6 : i.val < 573 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨572, of_decide_eq_true rfl⟩).symm (satisfies572 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨573, of_decide_eq_true rfl⟩).symm (satisfies573 X) else if h5 : i.val < 576 then if h6 : i.val < 575 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨574, of_decide_eq_true rfl⟩).symm (satisfies574 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨575, of_decide_eq_true rfl⟩).symm (satisfies575 X) else if h6 : i.val < 577 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨576, of_decide_eq_true rfl⟩).symm (satisfies576 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨577, of_decide_eq_true rfl⟩).symm (satisfies577 X) else if h4 : i.val < 582 then if h5 : i.val < 580 then if h6 : i.val < 579 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨578, of_decide_eq_true rfl⟩).symm (satisfies578 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨579, of_decide_eq_true rfl⟩).symm (satisfies579 X) else if h6 : i.val < 581 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨580, of_decide_eq_true rfl⟩).symm (satisfies580 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨581, of_decide_eq_true rfl⟩).symm (satisfies581 X) else if h5 : i.val < 584 then if h6 : i.val < 583 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨582, of_decide_eq_true rfl⟩).symm (satisfies582 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨583, of_decide_eq_true rfl⟩).symm (satisfies583 X) else if h6 : i.val < 585 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨584, of_decide_eq_true rfl⟩).symm (satisfies584 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨585, of_decide_eq_true rfl⟩).symm (satisfies585 X) else if h3 : i.val < 594 then if h4 : i.val < 590 then if h5 : i.val < 588 then if h6 : i.val < 587 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h2)) : i = ⟨586, of_decide_eq_true rfl⟩).symm (satisfies586 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨587, of_decide_eq_true rfl⟩).symm (satisfies587 X) else if h6 : i.val < 589 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨588, of_decide_eq_true rfl⟩).symm (satisfies588 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨589, of_decide_eq_true rfl⟩).symm (satisfies589 X) else if h5 : i.val < 592 then if h6 : i.val < 591 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨590, of_decide_eq_true rfl⟩).symm (satisfies590 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨591, of_decide_eq_true rfl⟩).symm (satisfies591 X) else if h6 : i.val < 593 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨592, of_decide_eq_true rfl⟩).symm (satisfies592 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨593, of_decide_eq_true rfl⟩).symm (satisfies593 X) else if h4 : i.val < 598 then if h5 : i.val < 596 then if h6 : i.val < 595 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h3)) : i = ⟨594, of_decide_eq_true rfl⟩).symm (satisfies594 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨595, of_decide_eq_true rfl⟩).symm (satisfies595 X) else if h6 : i.val < 597 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨596, of_decide_eq_true rfl⟩).symm (satisfies596 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨597, of_decide_eq_true rfl⟩).symm (satisfies597 X) else if h5 : i.val < 600 then if h6 : i.val < 599 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h4)) : i = ⟨598, of_decide_eq_true rfl⟩).symm (satisfies598 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h6)) : i = ⟨599, of_decide_eq_true rfl⟩).symm (satisfies599 X) else if h6 : i.val < 601 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨600, of_decide_eq_true rfl⟩).symm (satisfies600 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨601, of_decide_eq_true rfl⟩).symm (satisfies601 X)
private theorem chunk2 (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 602 ≤ i.val) (hhi : i.val < 692) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 647 then if h1 : i.val < 624 then if h2 : i.val < 613 then if h3 : i.val < 607 then if h4 : i.val < 604 then if h5 : i.val < 603 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) hlo) : i = ⟨602, of_decide_eq_true rfl⟩).symm (satisfies602 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨603, of_decide_eq_true rfl⟩).symm (satisfies603 X) else if h5 : i.val < 605 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨604, of_decide_eq_true rfl⟩).symm (satisfies604 X) else if h6 : i.val < 606 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨605, of_decide_eq_true rfl⟩).symm (satisfies605 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨606, of_decide_eq_true rfl⟩).symm (satisfies606 X) else if h4 : i.val < 610 then if h5 : i.val < 608 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨607, of_decide_eq_true rfl⟩).symm (satisfies607 X) else if h6 : i.val < 609 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨608, of_decide_eq_true rfl⟩).symm (satisfies608 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨609, of_decide_eq_true rfl⟩).symm (satisfies609 X) else if h5 : i.val < 611 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨610, of_decide_eq_true rfl⟩).symm (satisfies610 X) else if h6 : i.val < 612 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨611, of_decide_eq_true rfl⟩).symm (satisfies611 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨612, of_decide_eq_true rfl⟩).symm (satisfies612 X) else if h3 : i.val < 618 then if h4 : i.val < 615 then if h5 : i.val < 614 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨613, of_decide_eq_true rfl⟩).symm (satisfies613 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨614, of_decide_eq_true rfl⟩).symm (satisfies614 X) else if h5 : i.val < 616 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨615, of_decide_eq_true rfl⟩).symm (satisfies615 X) else if h6 : i.val < 617 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨616, of_decide_eq_true rfl⟩).symm (satisfies616 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨617, of_decide_eq_true rfl⟩).symm (satisfies617 X) else if h4 : i.val < 621 then if h5 : i.val < 619 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨618, of_decide_eq_true rfl⟩).symm (satisfies618 X) else if h6 : i.val < 620 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨619, of_decide_eq_true rfl⟩).symm (satisfies619 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨620, of_decide_eq_true rfl⟩).symm (satisfies620 X) else if h5 : i.val < 622 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨621, of_decide_eq_true rfl⟩).symm (satisfies621 X) else if h6 : i.val < 623 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨622, of_decide_eq_true rfl⟩).symm (satisfies622 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨623, of_decide_eq_true rfl⟩).symm (satisfies623 X) else if h2 : i.val < 635 then if h3 : i.val < 629 then if h4 : i.val < 626 then if h5 : i.val < 625 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨624, of_decide_eq_true rfl⟩).symm (satisfies624 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨625, of_decide_eq_true rfl⟩).symm (satisfies625 X) else if h5 : i.val < 627 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨626, of_decide_eq_true rfl⟩).symm (satisfies626 X) else if h6 : i.val < 628 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨627, of_decide_eq_true rfl⟩).symm (satisfies627 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨628, of_decide_eq_true rfl⟩).symm (satisfies628 X) else if h4 : i.val < 632 then if h5 : i.val < 630 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨629, of_decide_eq_true rfl⟩).symm (satisfies629 X) else if h6 : i.val < 631 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨630, of_decide_eq_true rfl⟩).symm (satisfies630 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨631, of_decide_eq_true rfl⟩).symm (satisfies631 X) else if h5 : i.val < 633 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨632, of_decide_eq_true rfl⟩).symm (satisfies632 X) else if h6 : i.val < 634 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨633, of_decide_eq_true rfl⟩).symm (satisfies633 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨634, of_decide_eq_true rfl⟩).symm (satisfies634 X) else if h3 : i.val < 641 then if h4 : i.val < 638 then if h5 : i.val < 636 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨635, of_decide_eq_true rfl⟩).symm (satisfies635 X) else if h6 : i.val < 637 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨636, of_decide_eq_true rfl⟩).symm (satisfies636 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨637, of_decide_eq_true rfl⟩).symm (satisfies637 X) else if h5 : i.val < 639 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨638, of_decide_eq_true rfl⟩).symm (satisfies638 X) else if h6 : i.val < 640 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨639, of_decide_eq_true rfl⟩).symm (satisfies639 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨640, of_decide_eq_true rfl⟩).symm (satisfies640 X) else if h4 : i.val < 644 then if h5 : i.val < 642 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨641, of_decide_eq_true rfl⟩).symm (satisfies641 X) else if h6 : i.val < 643 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨642, of_decide_eq_true rfl⟩).symm (satisfies642 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨643, of_decide_eq_true rfl⟩).symm (satisfies643 X) else if h5 : i.val < 645 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨644, of_decide_eq_true rfl⟩).symm (satisfies644 X) else if h6 : i.val < 646 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨645, of_decide_eq_true rfl⟩).symm (satisfies645 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h0) (Nat.not_lt.mp h6)) : i = ⟨646, of_decide_eq_true rfl⟩).symm (satisfies646 X) else if h1 : i.val < 669 then if h2 : i.val < 658 then if h3 : i.val < 652 then if h4 : i.val < 649 then if h5 : i.val < 648 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h0)) : i = ⟨647, of_decide_eq_true rfl⟩).symm (satisfies647 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨648, of_decide_eq_true rfl⟩).symm (satisfies648 X) else if h5 : i.val < 650 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨649, of_decide_eq_true rfl⟩).symm (satisfies649 X) else if h6 : i.val < 651 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨650, of_decide_eq_true rfl⟩).symm (satisfies650 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨651, of_decide_eq_true rfl⟩).symm (satisfies651 X) else if h4 : i.val < 655 then if h5 : i.val < 653 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨652, of_decide_eq_true rfl⟩).symm (satisfies652 X) else if h6 : i.val < 654 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨653, of_decide_eq_true rfl⟩).symm (satisfies653 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨654, of_decide_eq_true rfl⟩).symm (satisfies654 X) else if h5 : i.val < 656 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨655, of_decide_eq_true rfl⟩).symm (satisfies655 X) else if h6 : i.val < 657 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨656, of_decide_eq_true rfl⟩).symm (satisfies656 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨657, of_decide_eq_true rfl⟩).symm (satisfies657 X) else if h3 : i.val < 663 then if h4 : i.val < 660 then if h5 : i.val < 659 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨658, of_decide_eq_true rfl⟩).symm (satisfies658 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨659, of_decide_eq_true rfl⟩).symm (satisfies659 X) else if h5 : i.val < 661 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨660, of_decide_eq_true rfl⟩).symm (satisfies660 X) else if h6 : i.val < 662 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨661, of_decide_eq_true rfl⟩).symm (satisfies661 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨662, of_decide_eq_true rfl⟩).symm (satisfies662 X) else if h4 : i.val < 666 then if h5 : i.val < 664 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨663, of_decide_eq_true rfl⟩).symm (satisfies663 X) else if h6 : i.val < 665 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨664, of_decide_eq_true rfl⟩).symm (satisfies664 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨665, of_decide_eq_true rfl⟩).symm (satisfies665 X) else if h5 : i.val < 667 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨666, of_decide_eq_true rfl⟩).symm (satisfies666 X) else if h6 : i.val < 668 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨667, of_decide_eq_true rfl⟩).symm (satisfies667 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h1) (Nat.not_lt.mp h6)) : i = ⟨668, of_decide_eq_true rfl⟩).symm (satisfies668 X) else if h2 : i.val < 680 then if h3 : i.val < 674 then if h4 : i.val < 671 then if h5 : i.val < 670 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h1)) : i = ⟨669, of_decide_eq_true rfl⟩).symm (satisfies669 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h5)) : i = ⟨670, of_decide_eq_true rfl⟩).symm (satisfies670 X) else if h5 : i.val < 672 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨671, of_decide_eq_true rfl⟩).symm (satisfies671 X) else if h6 : i.val < 673 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨672, of_decide_eq_true rfl⟩).symm (satisfies672 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨673, of_decide_eq_true rfl⟩).symm (satisfies673 X) else if h4 : i.val < 677 then if h5 : i.val < 675 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨674, of_decide_eq_true rfl⟩).symm (satisfies674 X) else if h6 : i.val < 676 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨675, of_decide_eq_true rfl⟩).symm (satisfies675 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨676, of_decide_eq_true rfl⟩).symm (satisfies676 X) else if h5 : i.val < 678 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨677, of_decide_eq_true rfl⟩).symm (satisfies677 X) else if h6 : i.val < 679 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨678, of_decide_eq_true rfl⟩).symm (satisfies678 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h2) (Nat.not_lt.mp h6)) : i = ⟨679, of_decide_eq_true rfl⟩).symm (satisfies679 X) else if h3 : i.val < 686 then if h4 : i.val < 683 then if h5 : i.val < 681 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h2)) : i = ⟨680, of_decide_eq_true rfl⟩).symm (satisfies680 X) else if h6 : i.val < 682 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨681, of_decide_eq_true rfl⟩).symm (satisfies681 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨682, of_decide_eq_true rfl⟩).symm (satisfies682 X) else if h5 : i.val < 684 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨683, of_decide_eq_true rfl⟩).symm (satisfies683 X) else if h6 : i.val < 685 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨684, of_decide_eq_true rfl⟩).symm (satisfies684 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h3) (Nat.not_lt.mp h6)) : i = ⟨685, of_decide_eq_true rfl⟩).symm (satisfies685 X) else if h4 : i.val < 689 then if h5 : i.val < 687 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h3)) : i = ⟨686, of_decide_eq_true rfl⟩).symm (satisfies686 X) else if h6 : i.val < 688 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨687, of_decide_eq_true rfl⟩).symm (satisfies687 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h4) (Nat.not_lt.mp h6)) : i = ⟨688, of_decide_eq_true rfl⟩).symm (satisfies688 X) else if h5 : i.val < 690 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h5) (Nat.not_lt.mp h4)) : i = ⟨689, of_decide_eq_true rfl⟩).symm (satisfies689 X) else if h6 : i.val < 691 then Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ h6) (Nat.not_lt.mp h5)) : i = ⟨690, of_decide_eq_true rfl⟩).symm (satisfies690 X) else Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) (Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ hhi) (Nat.not_lt.mp h6)) : i = ⟨691, of_decide_eq_true rfl⟩).symm (satisfies691 X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Clause satisfaction for canonical clauses in `[346, 692)`. -/
theorem satisfies_shard (X : Type u) [TopologicalSpace X] (i : Fin 2767) (hlo : 346 ≤ i.val) (hhi : i.val < 692) : Satisfies (clauses i) (topologyRow X) :=
  if h0 : i.val < 474 then chunk0 X i hlo h0 else if h1 : i.val < 602 then chunk1 X i (Nat.not_lt.mp h0) h1 else chunk2 X i (Nat.not_lt.mp h1) hhi
end TopologyByExample.Generated.StudyTheory.Shard01
