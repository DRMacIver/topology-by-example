/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Joint
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.LeafBundle003
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FanBridgeTreeLabels
public import TopologyByExample.Spaces.GoodManifoldPart05
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.SequentialBridgeTreeLabels
public import TopologyByExample.Spaces.TinyBundle011
public import TopologyByExample.Spaces.TinyBundle018
public import TopologyByExample.Spaces.UniformBridgeTreeCover
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle067
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsMisc`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 11 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsMisc
/-- Half-award (`consistent`) for `TBE-OP-0414` under `pfa, tower-number-continuum`. -/
theorem tbe_op_0414 (h_ax : SetTheory.PFA ∧ towerNumber = Cardinal.continuum.{0} ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    RecentProgress3Part1.HomogeneousCompactCountablyTightConvergentSequence := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2.1
  have hQ : ∀ (x : Type) [TopologicalSpace x], ((¬ (Finite (x))) ∧ (CompactSpace (x)) ∧
      (T2Space (x)) ∧ (HomogeneousSpace (x)) ∧ (CountablyTightSpace (x))) →
      (HasNontrivialConvergentSequence (x)) := by
    intro x _
    classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) → (KCSquare (X)) := by
      intro X _ h1
      let := h1
      exact (kcSquare_of_t2Space : KCSquare (X))
    have _imp0 := @_imp_gen0 (x) inferInstance
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) → (T1Space (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : T1Space (X))
    have _imp1 := @_imp_gen1 (x) inferInstance
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
        (CompactSpace (X)) → (Finite (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (AnticompactSpace.finite : Finite (X))
    have _imp2 := @_imp_gen2 (x) inferInstance
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
        (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
      intro X _ h1 h2
      let := h1
      exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2 :
          SequentiallyDiscreteSpace (X))
    have _imp3 := @_imp_gen3 (x) inferInstance
    have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (SetTheory.PFA) →
        (towerNumber = Cardinal.continuum) → (KCSquare (X)) → (CountablyTightSpace (X)) →
        (SequentiallyDiscreteSpace (X)) → (AnticompactSpace (X)) := by
      intro X _ a1 a2 h1 h2 h3
      let := h1
      let := h2
      let := h3
      exact (CompactHausdorff.anticompact_of_pfa_tower_kcSquare a1 a2 : AnticompactSpace (X))
    have _imp4 := @_imp_gen4 (x) inferInstance
    grind
  intro X _ hInf hC hT2 hHom hCT
  exact @hQ X _ ⟨not_finite_iff_infinite.mpr hInf, hC, hT2, ⟨hHom⟩, hCT⟩

/-- Half-award (`consistent`) for `TBE-OP-10413` under `club-guessing-star`. -/
theorem tbe_op_10413 (h_ax : OrdinalCombinatorics.ClubGuessingStar) :
    FrontierMined.Curated100Frontier10413 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyRelativelyCompactSpace (x)) ∧
      (NormalSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨GoodManifold.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (weaklyLocallyCompactSpace_of_locallyCompactSpace : WeaklyLocallyCompactSpace
            (X))
      have _imp1 := @_imp_gen1 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocalModels.Variable false (X)) →
          (LocallyMetrizableSpace (X)) := by
        intro X _ h1
        exact (LocalModels.Variable.local_metric_space h1 : LocallyMetrizableSpace (X))
      have _imp2 := @_imp_gen2 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (LocallyMetrizableSpace (X)) →
          (LocallyPseudoMetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyPseudoMetrizableSpace.of_locallyMetrizable : LocallyPseudoMetrizableSpace
            (X))
      have _imp3 := @_imp_gen3 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (LocalModels.Fixed false (X)) →
          (LocalModels.Variable false (X)) := by
        intro X _ h1
        exact (LocalModels.Fixed.variable h1 : LocalModels.Variable false (X))
      have _imp4 := @_imp_gen4 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X],
          (LocallyPseudoMetrizableSpace (X)) → (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyPseudoMetrizableSpace.r0 : R0Space (X))
      have _imp5 := @_imp_gen5 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) → (R0Space (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp6 := @_imp_gen6 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace :
            LocallyRelativelyCompactSpace (X))
      have _imp7 := @_imp_gen7 (GoodManifold.Space h_ax0) inferInstance
      have _fact8 : LocallyCompactSpace (GoodManifold.Space h_ax0) :=
          Theorems.MediumCluster9MainClosures.goodManifold_locallyCompactSpace h_ax0
      have _fact9 : LocalModels.Fixed false (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.charts h_ax0
      have _fact10 : NormalSpace (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.normalSpace h_ax0
      grind
    constructor
    · exact by exact GoodManifold.normalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablyParacompactSpace (X)) →
          (CountablyMetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyMetacompactSpace (X))
      have _imp0 := @_imp_gen0 (GoodManifold.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyMetacompactSpace (GoodManifold.Space h_ax0)) :=
          by exact GoodManifold.not_countablyMetacompactSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10607` under `continuum-power-aleph-one`. -/
theorem tbe_op_10607 (h_ax : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier10607 := by
  refine ⟨OmegaOneArensFort, inferInstance, inferInstance, ?_,
    OmegaOneArensFort.not_radialSpace⟩
  rw [← Cardinals.weight_le_continuum_iff]
  refine (Cardinals.weight_le_max_card_character _).trans
    (max_le ?_ ?_)
  · rw [Cardinals.card, Cardinals.Standard.omegaArens_size]
    exact max_le Cardinal.aleph0_le_continuum Cardinal.aleph_one_le_continuum
  · rw [Cardinals.Standard.omegaArens_character]
    exact Cardinals.Standard.dominatingOne_le_power_aleph_one.trans h_ax.le

/-- Half-award (`consistent`) for `TBE-OP-4521` under `martins-axiom-aleph-one, nsv-tower`. -/
theorem tbe_op_4521 (h_ax : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    OrdinalCombinatorics.ExistsNSVTower) :
    FrontierMined.ChFrontier01CccAndNotCountTightAndT5 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (¬ (CountablyTightSpace (x))) ∧ (CompletelyNormalSpace (x)) := by
    refine ⟨NsvGammaNCompact.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · exact NsvGammaNCompact.compactSpace h_ax0 h_ax1
    constructor
    · exact NsvGammaNCompact.t2Space h_ax0 h_ax1
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_separableSpace : ∀ S : Set (Set (X)), (∀ s ∈ S,
            IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (NsvGammaNCompact.Space h_ax0 h_ax1) inferInstance
      have _fact1 : TopologicalSpace.SeparableSpace (NsvGammaNCompact.Space h_ax0 h_ax1) :=
          NsvGammaNCompact.separableSpace h_ax0 h_ax1
      grind
    constructor
    · exact NsvGammaNCompact.not_countablyTightSpace h_ax0 h_ax1
    · exact NsvGammaNCompact.completelyNormalSpace h_ax0 h_ax1
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7194` under `splitting-number-aleph-one,
    continuum-power-aleph-one`. -/
theorem tbe_op_7194 (h_ax : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier7194 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) = Cardinal.continuum) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (AnticompactSpace (x))) := by
    refine ⟨Fedorchuk77Conn.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DiscreteTopology (X)) →
          (LocallyFiniteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.of_discrete : LocallyFiniteSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCountableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyCountableSpace.countablyTightSpace : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyFiniteSpace (X)) →
          (LocallyCountableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.locally_countable : LocallyCountableSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (StronglyConnectedSpace (X)) →
          (BasicallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (stronglyConnected_basicallyDisconnected : BasicallyDisconnectedSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (BasicallyDisconnectedSpace (X)) →
          (RealcompactSpace (X)) → (TotallySeparatedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T309 _ _ inferInstance
            inferInstance hn) : TotallySeparatedSpace (X))
      have _imp5 := @_imp_gen5 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) → (¬(Cardinal.mk (X) < Cardinal.continuum)) →
          (Cardinal.mk (X) = Cardinal.continuum) := by
        intro X _ h1 h2
        exact (CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk (X) =
            Cardinal.continuum)
      have _imp6 := @_imp_gen6 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp7 := @_imp_gen7 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) → (StronglyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 :
            StronglyConnectedSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (TotallyDisconnectedSpace (X)) → (DiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (discreteTopology_of_preconnectedSpace : DiscreteTopology (X))
      have _imp9 := @_imp_gen9 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact10 : Cardinal.mk (Fedorchuk77Conn.Space h_ax0 h_ax1) ≤ Cardinal.continuum :=
          Fedorchuk77Conn.cardinalityAtMostContinuum h_ax0 h_ax1
      have _fact11 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact12 : PreconnectedSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.preconnectedSpace h_ax0 h_ax1
      have _fact13 : ¬(CountablyTightSpace (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_countablyTightSpace h_ax0 h_ax1
      have _fact14 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_hasNontrivialConvergentSequence h_ax0 h_ax1
      have _fact4 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (HereditarilyLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (hereditarilyLindelofSpace_of_countable : HereditarilyLindelofSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact4 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact5 : ¬(∀ S : Set (Set (Fedorchuk77Conn.Space h_ax0 h_ax1)), (∀ s ∈ S, IsOpen s ∧
          s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := Fedorchuk77Conn.not_ccc h_ax0 h_ax1
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8064` under `splitting-number-aleph-one,
    continuum-power-aleph-one`. -/
theorem tbe_op_8064 (h_ax : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier8064 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) = Cardinal.continuum) ∧
      (CompactSpace (x)) ∧ (SequentiallyDiscreteSpace (x)) := by
    refine ⟨Fedorchuk77Conn.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DiscreteTopology (X)) →
          (LocallyFiniteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.of_discrete : LocallyFiniteSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCountableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyCountableSpace.countablyTightSpace : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyFiniteSpace (X)) →
          (LocallyCountableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.locally_countable : LocallyCountableSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (StronglyConnectedSpace (X)) →
          (BasicallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (stronglyConnected_basicallyDisconnected : BasicallyDisconnectedSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (BasicallyDisconnectedSpace (X)) →
          (RealcompactSpace (X)) → (TotallySeparatedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T309 _ _ inferInstance
            inferInstance hn) : TotallySeparatedSpace (X))
      have _imp5 := @_imp_gen5 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) → (¬(Cardinal.mk (X) < Cardinal.continuum)) →
          (Cardinal.mk (X) = Cardinal.continuum) := by
        intro X _ h1 h2
        exact (CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk (X) =
            Cardinal.continuum)
      have _imp6 := @_imp_gen6 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp7 := @_imp_gen7 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) → (StronglyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 :
            StronglyConnectedSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (TotallyDisconnectedSpace (X)) → (DiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (discreteTopology_of_preconnectedSpace : DiscreteTopology (X))
      have _imp9 := @_imp_gen9 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact10 : Cardinal.mk (Fedorchuk77Conn.Space h_ax0 h_ax1) ≤ Cardinal.continuum :=
          Fedorchuk77Conn.cardinalityAtMostContinuum h_ax0 h_ax1
      have _fact11 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact12 : PreconnectedSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.preconnectedSpace h_ax0 h_ax1
      have _fact13 : ¬(CountablyTightSpace (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_countablyTightSpace h_ax0 h_ax1
      have _fact14 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    constructor
    · exact Fedorchuk77Conn.compactSpace h_ax0 h_ax1
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_hasNontrivialConvergentSequence h_ax0 h_ax1
      have _fact4 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8273` under `splitting-number-aleph-one,
    continuum-power-aleph-one`. -/
theorem tbe_op_8273 (h_ax : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier8273 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) = Cardinal.continuum) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (SigmaCompactSpace (x) ∧
      WeaklyLocallyCompactSpace (x)) := by
    refine ⟨Fedorchuk77Conn.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DiscreteTopology (X)) →
          (LocallyFiniteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.of_discrete : LocallyFiniteSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCountableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyCountableSpace.countablyTightSpace : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyFiniteSpace (X)) →
          (LocallyCountableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.locally_countable : LocallyCountableSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (StronglyConnectedSpace (X)) →
          (BasicallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (stronglyConnected_basicallyDisconnected : BasicallyDisconnectedSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (BasicallyDisconnectedSpace (X)) →
          (RealcompactSpace (X)) → (TotallySeparatedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T309 _ _ inferInstance
            inferInstance hn) : TotallySeparatedSpace (X))
      have _imp5 := @_imp_gen5 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) → (¬(Cardinal.mk (X) < Cardinal.continuum)) →
          (Cardinal.mk (X) = Cardinal.continuum) := by
        intro X _ h1 h2
        exact (CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk (X) =
            Cardinal.continuum)
      have _imp6 := @_imp_gen6 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp7 := @_imp_gen7 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) → (StronglyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 :
            StronglyConnectedSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (TotallyDisconnectedSpace (X)) → (DiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (discreteTopology_of_preconnectedSpace : DiscreteTopology (X))
      have _imp9 := @_imp_gen9 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact10 : Cardinal.mk (Fedorchuk77Conn.Space h_ax0 h_ax1) ≤ Cardinal.continuum :=
          Fedorchuk77Conn.cardinalityAtMostContinuum h_ax0 h_ax1
      have _fact11 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact12 : PreconnectedSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.preconnectedSpace h_ax0 h_ax1
      have _fact13 : ¬(CountablyTightSpace (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_countablyTightSpace h_ax0 h_ax1
      have _fact14 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_hasNontrivialConvergentSequence h_ax0 h_ax1
      have _fact4 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (SigmaCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SigmaCompactSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) →
          (SigmaCompactSpace (X) ∧ WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace :
            SigmaCompactSpace (X) ∧ WeaklyLocallyCompactSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact3 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8485` under `splitting-number-aleph-one,
    continuum-power-aleph-one`. -/
theorem tbe_op_8485 (h_ax : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier8485 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) = Cardinal.continuum) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (SigmaCompactSpace (x)) := by
    refine ⟨Fedorchuk77Conn.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DiscreteTopology (X)) →
          (LocallyFiniteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.of_discrete : LocallyFiniteSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCountableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyCountableSpace.countablyTightSpace : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyFiniteSpace (X)) →
          (LocallyCountableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.locally_countable : LocallyCountableSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (StronglyConnectedSpace (X)) →
          (BasicallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (stronglyConnected_basicallyDisconnected : BasicallyDisconnectedSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (BasicallyDisconnectedSpace (X)) →
          (RealcompactSpace (X)) → (TotallySeparatedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T309 _ _ inferInstance
            inferInstance hn) : TotallySeparatedSpace (X))
      have _imp5 := @_imp_gen5 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) → (¬(Cardinal.mk (X) < Cardinal.continuum)) →
          (Cardinal.mk (X) = Cardinal.continuum) := by
        intro X _ h1 h2
        exact (CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk (X) =
            Cardinal.continuum)
      have _imp6 := @_imp_gen6 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp7 := @_imp_gen7 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) → (StronglyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 :
            StronglyConnectedSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (TotallyDisconnectedSpace (X)) → (DiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (discreteTopology_of_preconnectedSpace : DiscreteTopology (X))
      have _imp9 := @_imp_gen9 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact10 : Cardinal.mk (Fedorchuk77Conn.Space h_ax0 h_ax1) ≤ Cardinal.continuum :=
          Fedorchuk77Conn.cardinalityAtMostContinuum h_ax0 h_ax1
      have _fact11 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact12 : PreconnectedSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.preconnectedSpace h_ax0 h_ax1
      have _fact13 : ¬(CountablyTightSpace (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_countablyTightSpace h_ax0 h_ax1
      have _fact14 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_hasNontrivialConvergentSequence h_ax0 h_ax1
      have _fact4 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (SigmaCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SigmaCompactSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact1 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8948` under `splitting-number-aleph-one,
    continuum-power-aleph-one`. -/
theorem tbe_op_8948 (h_ax : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier8948 := by
  let h_ax0 := h_ax.1
  let h_ax1 := h_ax.2
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) = Cardinal.continuum) ∧
      (CompactSpace (x)) ∧ (¬ (SeqCompactSpace (x))) := by
    refine ⟨Fedorchuk77Conn.Space h_ax0 h_ax1, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DiscreteTopology (X)) →
          (LocallyFiniteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.of_discrete : LocallyFiniteSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCountableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyCountableSpace.countablyTightSpace : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyFiniteSpace (X)) →
          (LocallyCountableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyFiniteSpace.locally_countable : LocallyCountableSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (StronglyConnectedSpace (X)) →
          (BasicallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (stronglyConnected_basicallyDisconnected : BasicallyDisconnectedSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (BasicallyDisconnectedSpace (X)) →
          (RealcompactSpace (X)) → (TotallySeparatedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T309 _ _ inferInstance
            inferInstance hn) : TotallySeparatedSpace (X))
      have _imp5 := @_imp_gen5 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) → (¬(Cardinal.mk (X) < Cardinal.continuum)) →
          (Cardinal.mk (X) = Cardinal.continuum) := by
        intro X _ h1 h2
        exact (CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk (X) =
            Cardinal.continuum)
      have _imp6 := @_imp_gen6 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp7 := @_imp_gen7 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) → (StronglyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 :
            StronglyConnectedSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (TotallyDisconnectedSpace (X)) → (DiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (discreteTopology_of_preconnectedSpace : DiscreteTopology (X))
      have _imp9 := @_imp_gen9 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact10 : Cardinal.mk (Fedorchuk77Conn.Space h_ax0 h_ax1) ≤ Cardinal.continuum :=
          Fedorchuk77Conn.cardinalityAtMostContinuum h_ax0 h_ax1
      have _fact11 : CompactSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.compactSpace h_ax0 h_ax1
      have _fact12 : PreconnectedSpace (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.preconnectedSpace h_ax0 h_ax1
      have _fact13 : ¬(CountablyTightSpace (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_countablyTightSpace h_ax0 h_ax1
      have _fact14 : T2Space (Fedorchuk77Conn.Space h_ax0 h_ax1) :=
          Fedorchuk77Conn.t2Space h_ax0 h_ax1
      grind
    constructor
    · exact Fedorchuk77Conn.compactSpace h_ax0 h_ax1
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (HereditarilyLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (hereditarilyLindelofSpace_of_countable : HereditarilyLindelofSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp1 := @_imp_gen1 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp2 := @_imp_gen2 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (Fedorchuk77Conn.Space h_ax0 h_ax1) inferInstance
      have _fact4 : ¬(∀ S : Set (Set (Fedorchuk77Conn.Space h_ax0 h_ax1)), (∀ s ∈ S, IsOpen s ∧
          s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := Fedorchuk77Conn.not_ccc h_ax0 h_ax1
      have _fact5 : ¬(HasNontrivialConvergentSequence (Fedorchuk77Conn.Space h_ax0 h_ax1)) :=
          Fedorchuk77Conn.not_hasNontrivialConvergentSequence h_ax0 h_ax1
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9383` under `continuum-above-aleph-two`. -/
theorem tbe_op_9383 (h_ax : (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum.{0}) :
    FrontierMined.Curated100Frontier9383 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) < Cardinal.continuum) ∧
      (UniqueSequentialLimitsSpace (x)) ∧ (¬ (CoherentSpace (x))) := by
    refine ⟨OmegaOnePlusOneDoubledEndpoint, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _fact0 : Cardinal.mk (OmegaOnePlusOneDoubledEndpoint) < Cardinal.continuum :=
          (OrdinalCardinalities.less_of_not_ch OrdinalCardinalityRemainder.doubledEndpoint
          (ne_of_gt ((Cardinal.aleph_lt_aleph.mpr (by norm_num)).trans h_ax0)))
      grind
    constructor
    · exact OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
    · exact OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9816` under `club-guessing-star`. -/
theorem tbe_op_9816 (h_ax : OrdinalCombinatorics.ClubGuessingStar) :
    FrontierMined.Curated100Frontier9816 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HomogeneousSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨GoodManifold.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (AcyclicSpace (X)) →
          (PreconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CWComplexes.acyclic_connected : PreconnectedSpace (X))
      have _imp0 := @_imp_gen0 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
          (StronglyLocallyHomogeneousSpace (X)) → (OpenOrbitsSpace (X)) := by
        intro X _ h1
        let := h1
        exact (HomeoGroups.slh_openOrbits : OpenOrbitsSpace (X))
      have _imp1 := @_imp_gen1 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (OpenOrbitsSpace (X)) →
          (PreconnectedSpace (X)) → (HomogeneousSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (HomeoGroups.openOrbits_connected_homogeneous : HomogeneousSpace (X))
      have _imp2 := @_imp_gen2 (GoodManifold.Space h_ax0) inferInstance
      have _fact3 : AcyclicSpace (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.acyclic h_ax0
      have _fact4 : StronglyLocallyHomogeneousSpace (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.stronglyLocal h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (weaklyLocallyCompactSpace_of_locallyCompactSpace : WeaklyLocallyCompactSpace
            (X))
      have _imp1 := @_imp_gen1 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocalModels.Variable false (X)) →
          (LocallyMetrizableSpace (X)) := by
        intro X _ h1
        exact (LocalModels.Variable.local_metric_space h1 : LocallyMetrizableSpace (X))
      have _imp2 := @_imp_gen2 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (LocallyMetrizableSpace (X)) →
          (LocallyPseudoMetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyPseudoMetrizableSpace.of_locallyMetrizable : LocallyPseudoMetrizableSpace
            (X))
      have _imp3 := @_imp_gen3 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (LocalModels.Fixed false (X)) →
          (LocalModels.Variable false (X)) := by
        intro X _ h1
        exact (LocalModels.Fixed.variable h1 : LocalModels.Variable false (X))
      have _imp4 := @_imp_gen4 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X],
          (LocallyPseudoMetrizableSpace (X)) → (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyPseudoMetrizableSpace.r0 : R0Space (X))
      have _imp5 := @_imp_gen5 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) → (R0Space (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp6 := @_imp_gen6 (GoodManifold.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace :
            LocallyRelativelyCompactSpace (X))
      have _imp7 := @_imp_gen7 (GoodManifold.Space h_ax0) inferInstance
      have _fact8 : LocallyCompactSpace (GoodManifold.Space h_ax0) :=
          Theorems.MediumCluster9MainClosures.goodManifold_locallyCompactSpace h_ax0
      have _fact9 : LocalModels.Fixed false (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.charts h_ax0
      have _fact10 : NormalSpace (GoodManifold.Space h_ax0) :=
          by exact GoodManifold.normalSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablyParacompactSpace (X)) →
          (CountablyMetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyMetacompactSpace (X))
      have _imp0 := @_imp_gen0 (GoodManifold.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyMetacompactSpace (GoodManifold.Space h_ax0)) :=
          by exact GoodManifold.not_countablyMetacompactSpace h_ax0
      grind
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsMisc
