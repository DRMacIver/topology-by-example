/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.Order
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.LeafBundle012
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin056
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsCH`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 21 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsCH
/-- Half-award (`consistent`) for `TBE-OP-0008` under `ch`. -/
theorem tbe_op_0008 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.NyikosProblem1 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (T2Space (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (FirstCountableTopology (x)) ∧
      (CountablyCompactSpace (x)) ∧ (¬ (CompactSpace (x))) := by
    refine ⟨(FranklinRajagopalan) × (FranklinRajagopalan), inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (WeaklyLocallyCompactSpace (X)) →
          (T2Space (X)) → (CechCompleteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CechCompleteSpace.of_weaklyLocallyCompact : CechCompleteSpace (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CechCompleteSpace (X)) →
          (CompletelyRegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1
        let := h1
        exact (tychonoff_of_cech : CompletelyRegularSpace (X) ∧ T2Space (X))
      have _imp1 := @_imp_gen1 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X) ∧
          T2Space (X)) → (T2Space (X)) := by
        intro X _ h1
        exact (PropertyCombinations.Tychonoff.toT2 h1 : T2Space (X))
      have _imp2 := @_imp_gen2 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _tr_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((CechCompleteSpace (X × Y)) ↔ ((CechCompleteSpace (X)) ∧
          (CechCompleteSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact CechCompleteSpace.prod_iff
      have _tr3 :=
          @_tr_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (CechCompleteSpace (X)) → (CechCompleteSpace (Y)) →
          (CechCompleteSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact CechCompleteSpace.prod
      have _tr_fwd3 :=
          @_tr_fwd_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen3
      have _fact4 : T2Space (FranklinRajagopalan) := FranklinRajagopalan.instT2Space
      have _fact5 : WeaklyLocallyCompactSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instWeaklyLocallyCompactSpace
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (CountablePiCharacter (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiCharacter.of_first : CountablePiCharacter (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiCharacter (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (CountablePiWeight (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.c2_2 _ _ inferInstance
            inferInstance hn) : CountablePiWeight (X))
      have _imp1 := @_imp_gen1 (FranklinRajagopalan) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiWeight (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiWeight.separable : TopologicalSpace.SeparableSpace (X))
      have _imp2 := @_imp_gen2 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _tr_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          ((CountablePiWeight (X)) → (CountablePiWeight (Y)) →
          (CountablePiWeight (X × Y))) := by
        intro X _ Y _
        exact CountablePiWeight.prod
      have _tr3 :=
          @_tr_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _fact4 : TopologicalSpace.SeparableSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instSeparableSpace
      have _fact5 : FirstCountableTopology (FranklinRajagopalan) :=
          (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
          (towerNumber_eq_aleph_one_of_continuum_eq h_ax0))
      grind
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (FirstCountableTopology (X)) → (FirstCountableTopology (Y)) →
          (FirstCountableTopology (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact inferInstance
      have _tr0 :=
          @_tr_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _fact1 : FirstCountableTopology (FranklinRajagopalan) :=
          (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
          (towerNumber_eq_aleph_one_of_continuum_eq h_ax0))
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((SeqCompactSpace (X × Y)) ↔ ((SeqCompactSpace (X)) ∧ (SeqCompactSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact CoreProductTransfers.seqCompactSpace_prod_iff
      have _tr1 :=
          @_tr_gen1 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen1 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (SeqCompactSpace (X)) → (SeqCompactSpace (Y)) → (SeqCompactSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact instSeqCompactSpaceProd
      have _tr_fwd1 :=
          @_tr_fwd_gen1 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen1
      have _fact2 : SeqCompactSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instSeqCompactSpace
      grind
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((CompactSpace (X × Y)) ↔ ((CompactSpace (X)) ∧ (CompactSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact compactSpace_prod_iff
      have _tr0 :=
          @_tr_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (CompactSpace (X)) → (CompactSpace (Y)) → (CompactSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact inferInstance
      have _tr_fwd0 :=
          @_tr_fwd_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen0
      have _fact1 : ¬(CompactSpace (FranklinRajagopalan)) :=
          FranklinRajagopalan.not_compactSpace
      have _cond2 : Nonempty (FranklinRajagopalan) := inferInstance
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-0369` under `ch`. -/
theorem tbe_op_0369 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings1.PearlClassic6SepCountablyCompactCtNoncompactZfc := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (RegularSpace (x)) ∧ (T1Space (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (CountablyCompactSpace (x)) ∧
      (CountablyTightSpace (x)) ∧ (¬ (CompactSpace (x))) := by
    refine ⟨FranklinRajagopalan, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp1 := @_imp_gen1 (FranklinRajagopalan) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (r0Space_of_t1Space : R0Space (X))
      have _imp2 := @_imp_gen2 (FranklinRajagopalan) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp3 := @_imp_gen3 (FranklinRajagopalan) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) → (R0Space (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp4 := @_imp_gen4 (FranklinRajagopalan) inferInstance
      have _fact5 : NormalSpace (FranklinRajagopalan) := FranklinRajagopalan.instNormalSpace
      have _fact6 : T2Space (FranklinRajagopalan) := FranklinRajagopalan.instT2Space
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FranklinRajagopalan) inferInstance
      have _fact2 : T2Space (FranklinRajagopalan) := FranklinRajagopalan.instT2Space
      grind
    constructor
    · exact FranklinRajagopalan.instSeparableSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _fact1 : SeqCompactSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instSeqCompactSpace
      grind
    constructor
    · classical
      by_contra h_neg
      have _fact0 : CountablyTightSpace (FranklinRajagopalan) :=
          (TailCleanup2MainClosures.franklinRajagopalan_countablyTightSpace_of_towerNumber_eq
          (towerNumber_eq_aleph_one_of_continuum_eq h_ax0))
      grind
    · exact FranklinRajagopalan.not_compactSpace
  exact hQ

/-- Half-award (`consistent_not`) for `TBE-OP-10161` under `ch`. -/
theorem tbe_op_10161 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrontierMined.Curated100Frontier10161 := by
  let h_ax0 := h_ax
  have hQ : ¬ (∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) < Cardinal.continuum) ∧
      (CountablyCompactSpace (x)) ∧ (¬ (SeqCompactSpace (x)))) := by
    classical
    rw [not_exists]; intro x
    rw [not_exists]; intro _t_x; let := _t_x
    classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
        (LindelofSpace (X)) := by
      intro X _ h1
      let := h1
      exact (inferInstance : LindelofSpace (X))
    have _imp0 := @_imp_gen0 (x) inferInstance
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (Countable (X)) → (SeqCompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (seqCompactSpace_of_compactSpace_of_countable : SeqCompactSpace (X))
    have _imp1 := @_imp_gen1 (x) inferInstance
    have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LindelofSpace (X)) →
        (CountablyCompactSpace (X)) → (CompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (LindelofSpace.compactSpace : CompactSpace (X))
    have _imp2 := @_imp_gen2 (x) inferInstance
    have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X],
        (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (X) < Cardinal.continuum) →
        (Countable (X)) := by
      intro X _ a1 h1
      exact (SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum a1 h1 :
          Countable (X))
    have _imp3 := @_imp_gen3 (x) inferInstance
    grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-1371` under `ch`. -/
theorem tbe_op_1371 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.Vol1ZfcCompletelyNormalScatteredNonZd := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (T2Space (x)) ∧
      (CompletelyNormalSpace (x)) ∧ (ScatteredSpace (x)) ∧ (¬ (ZeroDimensionalSpace (x))) := by
    refine ⟨CHScattered.Single h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (CHScattered.Single h_ax0) inferInstance
      have _fact1 : PerfectlyNormalSpace (CHScattered.Single h_ax0) := inferInstance
      grind
    constructor
    · exact inferInstance
    · exact CHScattered.Single.not_zeroDimensionalSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-1776` under `ch`. -/
theorem tbe_op_1776 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CompactaAndHomogeneity.EgtCompactRadialCccNonFrechetZfc := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (RadialSpace (x)) ∧ ((Cardinals.cellularity (x)) ≤ (Cardinal.aleph0)) ∧
      (¬ (FrechetUrysohnSpace (x))) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
    constructor
    · exact NyikosBellaChRadial.radialSpace h_ax0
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
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : TopologicalSpace.SeparableSpace (NyikosBellaChRadial.Space h_ax0) :=
          NyikosBellaChRadial.separableSpace h_ax0
      have _cb2 := Cardinals.cellularity_eq_aleph0_iff (X := NyikosBellaChRadial.Space h_ax0)
      have _cb3 := Cardinals.aleph0_le_cellularity (NyikosBellaChRadial.Space h_ax0)
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (SequentialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SequentialSpace (X))
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact2 : ¬(CountablyTightSpace (NyikosBellaChRadial.Space h_ax0)) :=
          NyikosBellaChRadial.not_countablyTightSpace h_ax0
      grind
  obtain ⟨X, tX, hC, hT2, hRad, hCell, hNotFU⟩ := hQ
  refine ⟨X, tX, hC, hT2, hRad, ?_, hNotFU⟩
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hOpen, hDisj, rfl⟩
  have hccc := (Cardinals.cellularity_eq_aleph0_iff (X := X)).mp
    (le_antisymm hCell (Cardinals.aleph0_le_cellularity X))
  exact Cardinal.le_aleph0_iff_set_countable.mpr (hccc 𝒰 hOpen hDisj)

/-- Half-award (`consistent`) for `TBE-OP-4818` under `ch`. -/
theorem tbe_op_4818 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier29C1AndNotHparAndT5 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (FirstCountableTopology (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) ∧
      (CompletelyNormalSpace (x)) := by
    refine ⟨LuzinCombCompact.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact LuzinCombCompact.compactSpace
    constructor
    · exact LuzinCombCompact.t2Space
    constructor
    · exact LuzinCombCompact.firstCountableTopology
    constructor
    · exact LuzinCombCompact.not_hereditarilyParacompactSpace
    · exact LuzinCombCompact.completelyNormalSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4820` under `ch`. -/
theorem tbe_op_4820 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier31CccAndNotFuAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (¬ (FrechetUrysohnSpace (x))) ∧ (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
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
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : TopologicalSpace.SeparableSpace (NyikosBellaChRadial.Space h_ax0) :=
          NyikosBellaChRadial.separableSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (SequentialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SequentialSpace (X))
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact2 : ¬(CountablyTightSpace (NyikosBellaChRadial.Space h_ax0)) :=
          NyikosBellaChRadial.not_countablyTightSpace h_ax0
      grind
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4821` under `ch`. -/
theorem tbe_op_4821 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier32CccAndNotSequentialAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (¬ (SequentialSpace (x))) ∧ (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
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
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : TopologicalSpace.SeparableSpace (NyikosBellaChRadial.Space h_ax0) :=
          NyikosBellaChRadial.separableSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyTightSpace (NyikosBellaChRadial.Space h_ax0)) :=
          NyikosBellaChRadial.not_countablyTightSpace h_ax0
      grind
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4822` under `ch`. -/
theorem tbe_op_4822 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier33CccAndNotCountTightAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (¬ (CountablyTightSpace (x))) ∧ (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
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
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : TopologicalSpace.SeparableSpace (NyikosBellaChRadial.Space h_ax0) :=
          NyikosBellaChRadial.separableSpace h_ax0
      grind
    constructor
    · exact NyikosBellaChRadial.not_countablyTightSpace h_ax0
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4841` under `ch`. -/
theorem tbe_op_4841 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier40SeparableAndNotFuAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (FrechetUrysohnSpace (x))) ∧
      (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
    constructor
    · exact NyikosBellaChRadial.separableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (SequentialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SequentialSpace (X))
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact2 : ¬(CountablyTightSpace (NyikosBellaChRadial.Space h_ax0)) :=
          NyikosBellaChRadial.not_countablyTightSpace h_ax0
      grind
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4842` under `ch`. -/
theorem tbe_op_4842 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier41SeparableAndNotSequentialAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (SequentialSpace (x))) ∧
      (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
    constructor
    · exact NyikosBellaChRadial.separableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp0 := @_imp_gen0 (NyikosBellaChRadial.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyTightSpace (NyikosBellaChRadial.Space h_ax0)) :=
          NyikosBellaChRadial.not_countablyTightSpace h_ax0
      grind
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4843` under `ch`. -/
theorem tbe_op_4843 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ChFrontier42SeparableAndNotCountTightAndRadial := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (CountablyTightSpace (x))) ∧
      (RadialSpace (x)) := by
    refine ⟨NyikosBellaChRadial.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact NyikosBellaChRadial.compactSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.t2Space h_ax0
    constructor
    · exact NyikosBellaChRadial.separableSpace h_ax0
    constructor
    · exact NyikosBellaChRadial.not_countablyTightSpace h_ax0
    · exact NyikosBellaChRadial.radialSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5013` under `ch`. -/
theorem tbe_op_5013 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (¬ (TopologicalSpace.IsCompletelyMetrizableSpace (x))) ∧
      (LocallyPathConnectedSpace (x)) ∧ (PerfectlyNormalSpace (x)) ∧ (T1Space (x)) := by
    refine ⟨FilippovDisk h_ax0, inferInstance, ?_⟩
    constructor
    · exact FilippovDisk.compactSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.MetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (metrizableSpace_of_isCompletelyMetrizableSpace :
            TopologicalSpace.MetrizableSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : ¬(TopologicalSpace.MetrizableSpace (FilippovDisk h_ax0)) :=
          FilippovDisk.not_metrizableSpace h_ax0
      grind
    constructor
    · exact FilippovDisk.locallyPathConnectedSpace h_ax0
    constructor
    · exact FilippovDisk.perfectlyNormalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _fact2 : T2Space (FilippovDisk h_ax0) := FilippovDisk.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5207` under `ch`. -/
theorem tbe_op_5207 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865
        := by
  have hfc : FirstCountableTopology FranklinRajagopalan :=
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
      (towerNumber_eq_aleph_one_of_continuum_eq h_ax)
  have hcc : CountablyCompactSpace FranklinRajagopalan := inferInstance
  let _ : CechCompleteSpace FranklinRajagopalan :=
    CechCompleteSpace.of_weaklyLocallyCompact
  let _ : CompletelyRegularSpace FranklinRajagopalan :=
    (tychonoff_of_cech (X := FranklinRajagopalan)).1
  have hnl : ¬ LindelofSpace FranklinRajagopalan := fun hl => by
    let := hl
    let _ : ParacompactSpace FranklinRajagopalan :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact FranklinRajagopalan.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  exact ⟨FranklinRajagopalan, inferInstance, hcc, hfc, hnl, inferInstance,
    inferInstance⟩

/-- Half-award (`consistent`) for `TBE-OP-5210` under `ch`. -/
theorem tbe_op_5210 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (¬ (CompactSpace (x))) ∧
      (CompletelyRegularSpace (x)) ∧ (FirstCountableTopology (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (SeqCompactSpace (x)) := by
    refine ⟨(FranklinRajagopalan) × (FranklinRajagopalan), inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((CompactSpace (X × Y)) ↔ ((CompactSpace (X)) ∧ (CompactSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact compactSpace_prod_iff
      have _tr0 :=
          @_tr_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (CompactSpace (X)) → (CompactSpace (Y)) → (CompactSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact inferInstance
      have _tr_fwd0 :=
          @_tr_fwd_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen0
      have _fact1 : ¬(CompactSpace (FranklinRajagopalan)) :=
          FranklinRajagopalan.not_compactSpace
      have _cond2 : Nonempty (FranklinRajagopalan) := inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (WeaklyLocallyCompactSpace (X)) →
          (T2Space (X)) → (CechCompleteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CechCompleteSpace.of_weaklyLocallyCompact : CechCompleteSpace (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CechCompleteSpace (X)) →
          (CompletelyRegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1
        let := h1
        exact (tychonoff_of_cech : CompletelyRegularSpace (X) ∧ T2Space (X))
      have _imp1 := @_imp_gen1 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X) ∧
          T2Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact (PropertyCombinations.Tychonoff.toCompletelyRegular h1 : CompletelyRegularSpace
            (X))
      have _imp2 := @_imp_gen2 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _tr_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((CechCompleteSpace (X × Y)) ↔ ((CechCompleteSpace (X)) ∧
          (CechCompleteSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact CechCompleteSpace.prod_iff
      have _tr3 :=
          @_tr_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (CechCompleteSpace (X)) → (CechCompleteSpace (Y)) →
          (CechCompleteSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact CechCompleteSpace.prod
      have _tr_fwd3 :=
          @_tr_fwd_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen3
      have _fact4 : T2Space (FranklinRajagopalan) := FranklinRajagopalan.instT2Space
      have _fact5 : WeaklyLocallyCompactSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instWeaklyLocallyCompactSpace
      grind
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (FirstCountableTopology (X)) → (FirstCountableTopology (Y)) →
          (FirstCountableTopology (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact inferInstance
      have _tr0 :=
          @_tr_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _fact1 : FirstCountableTopology (FranklinRajagopalan) :=
          (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
          (towerNumber_eq_aleph_one_of_continuum_eq h_ax0))
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (CountablePiCharacter (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiCharacter.of_first : CountablePiCharacter (X))
      have _imp0 := @_imp_gen0 (FranklinRajagopalan) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiCharacter (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (CountablePiWeight (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.c2_2 _ _ inferInstance
            inferInstance hn) : CountablePiWeight (X))
      have _imp1 := @_imp_gen1 (FranklinRajagopalan) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiWeight (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiWeight.separable : TopologicalSpace.SeparableSpace (X))
      have _imp2 := @_imp_gen2 ((FranklinRajagopalan) × (FranklinRajagopalan)) inferInstance
      have _tr_gen3 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          ((CountablePiWeight (X)) → (CountablePiWeight (Y)) →
          (CountablePiWeight (X × Y))) := by
        intro X _ Y _
        exact CountablePiWeight.prod
      have _tr3 :=
          @_tr_gen3 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _fact4 : TopologicalSpace.SeparableSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instSeparableSpace
      have _fact5 : FirstCountableTopology (FranklinRajagopalan) :=
          (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
          (towerNumber_eq_aleph_one_of_continuum_eq h_ax0))
      grind
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y],
          (Nonempty (X)) → (Nonempty (Y)) →
          ((SeqCompactSpace (X × Y)) ↔ ((SeqCompactSpace (X)) ∧ (SeqCompactSpace (Y)))) := by
        intro X _ Y _ c1 c2
        let := c1
        let := c2
        exact CoreProductTransfers.seqCompactSpace_prod_iff
      have _tr0 :=
          @_tr_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      have _tr_fwd_gen0 : ∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace
          Y], (SeqCompactSpace (X)) → (SeqCompactSpace (Y)) → (SeqCompactSpace (X × Y)) := by
        intro X _ Y _ h1 h2
        let := h1
        let := h2
        exact instSeqCompactSpaceProd
      have _tr_fwd0 :=
          @_tr_fwd_gen0 (FranklinRajagopalan) inferInstance (FranklinRajagopalan) inferInstance
      clear _tr_fwd_gen0
      have _fact1 : SeqCompactSpace (FranklinRajagopalan) :=
          FranklinRajagopalan.instSeqCompactSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5230` under `ch`. -/
theorem tbe_op_5230 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA5x102PerfectlyNormalAndLocallyConnectedAndNotSecondCHB7EDCA
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyConnectedSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (SecondCountableTopology (x))) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨FilippovDisk h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyPathConnectedSpace (X)) →
          (LocallyConnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LocallyConnectedSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : LocallyPathConnectedSpace (FilippovDisk h_ax0) :=
          FilippovDisk.locallyPathConnectedSpace h_ax0
      grind
    constructor
    · exact FilippovDisk.perfectlyNormalSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.MetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (metrizableSpace_of_isCompletelyMetrizableSpace :
            TopologicalSpace.MetrizableSpace (X))
      have _imp2 := @_imp_gen2 (FilippovDisk h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp3 := @_imp_gen3 (FilippovDisk h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (FrechetUrysohnSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : FrechetUrysohnSpace (X))
      have _imp4 := @_imp_gen4 (FilippovDisk h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (RadialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.frechetUrysohn_radial : RadialSpace (X))
      have _imp5 := @_imp_gen5 (FilippovDisk h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1
        exact (PropertyCombinations.Polish.toCompletelyMetrizable h1 :
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp6 := @_imp_gen6 (FilippovDisk h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp7 := @_imp_gen7 (FilippovDisk h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp8 := @_imp_gen8 (FilippovDisk h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp9 := @_imp_gen9 (FilippovDisk h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], ((RegularSpace (X) ∧
          T2Space (X)) ∧ CountableKNetwork (X)) → (CoreCompactSpace (X)) →
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T106 _ _ h1 inferInstance
            hn) : TopologicalSpace.SeparableSpace (X) ∧
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp10 := @_imp_gen10 (FilippovDisk h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp11 := @_imp_gen11 (FilippovDisk h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (RadialSpace (X)) → (SeqCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactRadialSeqCompact.seqCompactSpace : SeqCompactSpace (X))
      have _imp12 := @_imp_gen12 (FilippovDisk h_ax0) inferInstance
      have _imp_gen13 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (T2Space (X)) → (RegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (PropertyCombinations.RegularHausdorff.intro : RegularSpace (X) ∧ T2Space (X))
      have _imp13 := @_imp_gen13 (FilippovDisk h_ax0) inferInstance
      have _imp_gen14 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (PerfectlyNormalSpace (X)) → (FirstCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace :
            FirstCountableTopology (X))
      have _imp14 := @_imp_gen14 (FilippovDisk h_ax0) inferInstance
      have _imp_gen15 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp15 := @_imp_gen15 (FilippovDisk h_ax0) inferInstance
      have _imp_gen16 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (SeqCompactSpace (X)) → (CoreCompactSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T560 _ _ hn h1
            inferInstance) : CoreCompactSpace (X))
      have _imp16 := @_imp_gen16 (FilippovDisk h_ax0) inferInstance
      have _imp_gen17 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X) ∧ T2Space (X)) →
          (CountableKNetwork (X)) →
          ((RegularSpace (X) ∧ T2Space (X)) ∧ CountableKNetwork (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Networks.AlephZero.intro h1 : (RegularSpace (X) ∧ T2Space (X)) ∧
            CountableKNetwork (X))
      have _imp17 := @_imp_gen17 (FilippovDisk h_ax0) inferInstance
      have _fact18 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      have _fact19 : ¬(TopologicalSpace.MetrizableSpace (FilippovDisk h_ax0)) :=
          FilippovDisk.not_metrizableSpace h_ax0
      have _fact20 : PerfectlyNormalSpace (FilippovDisk h_ax0) :=
          FilippovDisk.perfectlyNormalSpace h_ax0
      have _fact21 : T2Space (FilippovDisk h_ax0) := FilippovDisk.t2Space h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : HereditarilySeparableSpace (FilippovDisk h_ax0) :=
          CompactHausdorff.filippovDisk_hereditarilySeparable h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5248` under `ch`. -/
theorem tbe_op_5248 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA4x120PerfectlyNormalAndLocallyPathConnectedAndNotSecH6E8FD5
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyCompactSpace (x)) ∧
      (LocallyPathConnectedSpace (x)) ∧ (PerfectlyNormalSpace (x)) ∧
      (¬ (SecondCountableTopology (x))) := by
    refine ⟨FilippovDisk h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      grind
    constructor
    · exact FilippovDisk.locallyPathConnectedSpace h_ax0
    constructor
    · exact FilippovDisk.perfectlyNormalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.MetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (metrizableSpace_of_isCompletelyMetrizableSpace :
            TopologicalSpace.MetrizableSpace (X))
      have _imp2 := @_imp_gen2 (FilippovDisk h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp3 := @_imp_gen3 (FilippovDisk h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (FrechetUrysohnSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : FrechetUrysohnSpace (X))
      have _imp4 := @_imp_gen4 (FilippovDisk h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (RadialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.frechetUrysohn_radial : RadialSpace (X))
      have _imp5 := @_imp_gen5 (FilippovDisk h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1
        exact (PropertyCombinations.Polish.toCompletelyMetrizable h1 :
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp6 := @_imp_gen6 (FilippovDisk h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp7 := @_imp_gen7 (FilippovDisk h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp8 := @_imp_gen8 (FilippovDisk h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp9 := @_imp_gen9 (FilippovDisk h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], ((RegularSpace (X) ∧
          T2Space (X)) ∧ CountableKNetwork (X)) → (CoreCompactSpace (X)) →
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T106 _ _ h1 inferInstance
            hn) : TopologicalSpace.SeparableSpace (X) ∧
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp10 := @_imp_gen10 (FilippovDisk h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp11 := @_imp_gen11 (FilippovDisk h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (RadialSpace (X)) → (SeqCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactRadialSeqCompact.seqCompactSpace : SeqCompactSpace (X))
      have _imp12 := @_imp_gen12 (FilippovDisk h_ax0) inferInstance
      have _imp_gen13 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (T2Space (X)) → (RegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (PropertyCombinations.RegularHausdorff.intro : RegularSpace (X) ∧ T2Space (X))
      have _imp13 := @_imp_gen13 (FilippovDisk h_ax0) inferInstance
      have _imp_gen14 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (PerfectlyNormalSpace (X)) → (FirstCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace :
            FirstCountableTopology (X))
      have _imp14 := @_imp_gen14 (FilippovDisk h_ax0) inferInstance
      have _imp_gen15 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp15 := @_imp_gen15 (FilippovDisk h_ax0) inferInstance
      have _imp_gen16 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (SeqCompactSpace (X)) → (CoreCompactSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T560 _ _ hn h1
            inferInstance) : CoreCompactSpace (X))
      have _imp16 := @_imp_gen16 (FilippovDisk h_ax0) inferInstance
      have _imp_gen17 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X) ∧ T2Space (X)) →
          (CountableKNetwork (X)) →
          ((RegularSpace (X) ∧ T2Space (X)) ∧ CountableKNetwork (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Networks.AlephZero.intro h1 : (RegularSpace (X) ∧ T2Space (X)) ∧
            CountableKNetwork (X))
      have _imp17 := @_imp_gen17 (FilippovDisk h_ax0) inferInstance
      have _fact18 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      have _fact19 : ¬(TopologicalSpace.MetrizableSpace (FilippovDisk h_ax0)) :=
          FilippovDisk.not_metrizableSpace h_ax0
      have _fact20 : PerfectlyNormalSpace (FilippovDisk h_ax0) :=
          FilippovDisk.perfectlyNormalSpace h_ax0
      have _fact21 : T2Space (FilippovDisk h_ax0) := FilippovDisk.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5252` under `ch`. -/
theorem tbe_op_5252 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA5x124PerfectlyNormalAndLocallyPathConnectedAndNotSecH0310F6
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LindelofSpace (x)) ∧
      (LocallyPathConnectedSpace (x)) ∧ (PerfectlyNormalSpace (x)) ∧
      (¬ (SecondCountableTopology (x))) ∧ (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨FilippovDisk h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (SigmaCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SigmaCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _fact2 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      grind
    constructor
    · exact FilippovDisk.locallyPathConnectedSpace h_ax0
    constructor
    · exact FilippovDisk.perfectlyNormalSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.MetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (metrizableSpace_of_isCompletelyMetrizableSpace :
            TopologicalSpace.MetrizableSpace (X))
      have _imp2 := @_imp_gen2 (FilippovDisk h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp3 := @_imp_gen3 (FilippovDisk h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (FrechetUrysohnSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : FrechetUrysohnSpace (X))
      have _imp4 := @_imp_gen4 (FilippovDisk h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (RadialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.frechetUrysohn_radial : RadialSpace (X))
      have _imp5 := @_imp_gen5 (FilippovDisk h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) →
          (TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1
        exact (PropertyCombinations.Polish.toCompletelyMetrizable h1 :
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp6 := @_imp_gen6 (FilippovDisk h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp7 := @_imp_gen7 (FilippovDisk h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp8 := @_imp_gen8 (FilippovDisk h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp9 := @_imp_gen9 (FilippovDisk h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], ((RegularSpace (X) ∧
          T2Space (X)) ∧ CountableKNetwork (X)) → (CoreCompactSpace (X)) →
          (TopologicalSpace.SeparableSpace (X) ∧
          TopologicalSpace.IsCompletelyMetrizableSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T106 _ _ h1 inferInstance
            hn) : TopologicalSpace.SeparableSpace (X) ∧
            TopologicalSpace.IsCompletelyMetrizableSpace (X))
      have _imp10 := @_imp_gen10 (FilippovDisk h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp11 := @_imp_gen11 (FilippovDisk h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (RadialSpace (X)) → (SeqCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactRadialSeqCompact.seqCompactSpace : SeqCompactSpace (X))
      have _imp12 := @_imp_gen12 (FilippovDisk h_ax0) inferInstance
      have _imp_gen13 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (T2Space (X)) → (RegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (PropertyCombinations.RegularHausdorff.intro : RegularSpace (X) ∧ T2Space (X))
      have _imp13 := @_imp_gen13 (FilippovDisk h_ax0) inferInstance
      have _imp_gen14 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (PerfectlyNormalSpace (X)) → (FirstCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace :
            FirstCountableTopology (X))
      have _imp14 := @_imp_gen14 (FilippovDisk h_ax0) inferInstance
      have _imp_gen15 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp15 := @_imp_gen15 (FilippovDisk h_ax0) inferInstance
      have _imp_gen16 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (SeqCompactSpace (X)) → (CoreCompactSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T560 _ _ hn h1
            inferInstance) : CoreCompactSpace (X))
      have _imp16 := @_imp_gen16 (FilippovDisk h_ax0) inferInstance
      have _imp_gen17 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X) ∧ T2Space (X)) →
          (CountableKNetwork (X)) →
          ((RegularSpace (X) ∧ T2Space (X)) ∧ CountableKNetwork (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Networks.AlephZero.intro h1 : (RegularSpace (X) ∧ T2Space (X)) ∧
            CountableKNetwork (X))
      have _imp17 := @_imp_gen17 (FilippovDisk h_ax0) inferInstance
      have _fact18 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      have _fact19 : ¬(TopologicalSpace.MetrizableSpace (FilippovDisk h_ax0)) :=
          FilippovDisk.not_metrizableSpace h_ax0
      have _fact20 : PerfectlyNormalSpace (FilippovDisk h_ax0) :=
          FilippovDisk.perfectlyNormalSpace h_ax0
      have _fact21 : T2Space (FilippovDisk h_ax0) := FilippovDisk.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5336` under `ch`. -/
theorem tbe_op_5336 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA5x222T1AndPerfectlyNormalAndLocallyPathConnectedAndNHC20CAC
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyPathConnectedSpace (x)) ∧
      (¬ (TopologicalSpace.MetrizableSpace (x))) ∧ (PerfectlyNormalSpace (x)) ∧ (T1Space (x)) ∧
      (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨FilippovDisk h_ax0, inferInstance, ?_⟩
    constructor
    · exact FilippovDisk.locallyPathConnectedSpace h_ax0
    constructor
    · exact FilippovDisk.not_metrizableSpace h_ax0
    constructor
    · exact FilippovDisk.perfectlyNormalSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FilippovDisk h_ax0) inferInstance
      have _fact2 : T2Space (FilippovDisk h_ax0) := FilippovDisk.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp0 := @_imp_gen0 (FilippovDisk h_ax0) inferInstance
      have _fact1 : CompactSpace (FilippovDisk h_ax0) := FilippovDisk.compactSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent_not`) for `TBE-OP-9382` under `ch`. -/
theorem tbe_op_9382 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrontierMined.Curated100Frontier9382 := by
  let h_ax0 := h_ax
  have hQ : ¬ (∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) < Cardinal.continuum) ∧
      (UniqueSequentialLimitsSpace (x)) ∧ (¬ (WellFilteredSpace (x)))) := by
    classical
    rw [not_exists]; intro x
    rw [not_exists]; intro _t_x; let := _t_x
    classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
        (UniqueSequentialLimitsSpace (X)) → (WellFilteredSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (wellFilteredSpace_of_countable : WellFilteredSpace (X))
    have _imp0 := @_imp_gen0 (x) inferInstance
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
        (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (X) < Cardinal.continuum) →
        (Countable (X)) := by
      intro X _ a1 h1
      exact (SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum a1 h1 :
          Countable (X))
    have _imp1 := @_imp_gen1 (x) inferInstance
    grind
  exact hQ

/-- Half-award (`consistent_not`) for `TBE-OP-9469` under `ch`. -/
theorem tbe_op_9469 (h_ax : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrontierMined.Curated100Frontier9469 := by
  let h_ax0 := h_ax
  have hQ : ¬ (∃ (x : Type) (_ : TopologicalSpace x), (Cardinal.mk (x) < Cardinal.continuum) ∧
      (CompactSpace (x)) ∧ (¬ (SeqCompactSpace (x)))) := by
    classical
    rw [not_exists]; intro x
    rw [not_exists]; intro _t_x; let := _t_x
    classical
    by_contra h_neg
    have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
        (Countable (X)) → (SeqCompactSpace (X)) := by
      intro X _ h1 h2
      let := h1
      let := h2
      exact (seqCompactSpace_of_compactSpace_of_countable : SeqCompactSpace (X))
    have _imp0 := @_imp_gen0 (x) inferInstance
    have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
        (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (X) < Cardinal.continuum) →
        (Countable (X)) := by
      intro X _ a1 h1
      exact (SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum a1 h1 :
          Countable (X))
    have _imp1 := @_imp_gen1 (x) inferInstance
    grind
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsCH
