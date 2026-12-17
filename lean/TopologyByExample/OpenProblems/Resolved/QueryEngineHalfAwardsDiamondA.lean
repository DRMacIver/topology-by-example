/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle056
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsDiamondA`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 25 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA
/-- Half-award (`consistent_not`) for `TBE-OP-0001` under `diamond`. -/
theorem tbe_op_0001 (h_ax : OrdinalCombinatorics.Diamond) :
    ¬ SetTheoreticFlagship.EfimovProblem := by
  let h_ax0 := h_ax
  have hQ : ¬ (∀ (x : Type) [TopologicalSpace x], ((¬ (Finite (x))) ∧ (CompactSpace (x)) ∧
      (T2Space (x))) → ((HasNontrivialConvergentSequence (x)) ∨ (ContainsBetaNat (x)))) := by
    classical
    rw [not_forall]; refine ⟨IvanovZdSquare.Space h_ax0, ?_⟩
    rw [not_forall]; refine ⟨inferInstance, ?_⟩
    classical
    rw [not_imp]
    constructor
    · constructor
      · classical
        by_contra h_neg
        have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
            (Cardinal.mk (X) < Cardinal.continuum) →
            (Cardinal.mk (X) ≤ Cardinal.continuum) := by
          intro X _ h1
          exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
              Cardinal.continuum)
        have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
        have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
            (Cardinal.mk (X) < Cardinal.continuum) := by
          intro X _ h1
          let := h1
          exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
        have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
        have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
            (Countable (X)) := by
          intro X _ h1
          let := h1
          exact (inferInstance : Countable (X))
        have _imp2 := @_imp_gen2 (IvanovZdSquare.Space h_ax0) inferInstance
        have _fact3 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
            IvanovZdSquare.not_cardinalityAtMostContinuum
        grind
      constructor
      · exact IvanovZdSquare.compactSpace
      · exact IvanovZdSquare.t2Space
    · classical
      rw [not_or]
      constructor
      · exact IvanovZdSquare.not_hasNontrivialConvergentSequence
      · exact IvanovZdSquare.not_containsBetaNat
  intro hP
  exact hQ (fun X _ ⟨hinf, hC, hT2⟩ => @hP X _ (not_finite_iff_infinite.mp hinf) hC hT2)

/-- Half-award (`consistent`) for `TBE-OP-0556` under `diamond`. -/
theorem tbe_op_0556 (h_ax : OrdinalCombinatorics.Diamond) :
    SetTheoreticFlagship.SubmetrizableDowkerSpace := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (NormalSpace (x)) ∧ (T1Space (x)) ∧
      (¬ (CountablyParacompactSpace (x))) ∧ (SubmetrizableSpace (x)) := by
    refine ⟨LuzinLevels.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact LuzinLevels.normal h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (IsGδ (Set.diagonal (X))) →
          (∀ x : (X), IsGδ ({x} : Set (X))) := by
        intro X _ h1
        exact (gdeltaPoints_of_gdeltaDiagonal h1 : ∀ x : (X), IsGδ ({x} : Set (X)))
      have _imp0 := @_imp_gen0 (LuzinLevels.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∀ x : (X), IsGδ ({x} : Set (X))) →
          (T1Space (X)) := by
        intro X _ h1
        exact (t1Space_of_gdeltaPoints h1 : T1Space (X))
      have _imp1 := @_imp_gen1 (LuzinLevels.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SeparableCompression (X)) →
          (SubmetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SeparableCompression.submetrizable : SubmetrizableSpace (X))
      have _imp2 := @_imp_gen2 (LuzinLevels.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SubmetrizableSpace (X)) →
          (IsGδ (Set.diagonal (X))) := by
        intro X _ h1
        let := h1
        exact (gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal (X)))
      have _imp3 := @_imp_gen3 (LuzinLevels.Space h_ax0) inferInstance
      have _fact4 : SeparableCompression (LuzinLevels.Space h_ax0) :=
          LuzinLevels.compression h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablyParacompactSpace (X)) →
          (CountablyMetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyMetacompactSpace (X))
      have _imp0 := @_imp_gen0 (LuzinLevels.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyMetacompactSpace (LuzinLevels.Space h_ax0)) :=
          LuzinLevels.not_countablyMetacompact h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SeparableCompression (X)) →
          (SubmetrizableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SeparableCompression.submetrizable : SubmetrizableSpace (X))
      have _imp0 := @_imp_gen0 (LuzinLevels.Space h_ax0) inferInstance
      have _fact1 : SeparableCompression (LuzinLevels.Space h_ax0) :=
          LuzinLevels.compression h_ax0
      grind
  obtain ⟨X, tX, hN, hT1, hNotCP, hSub⟩ := hQ
  exact ⟨X, tX, ⟨hN, hT1, hNotCP⟩, hSub⟩

/-- Half-award (`consistent`) for `TBE-OP-10163` under `diamond`. -/
theorem tbe_op_10163 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10163 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (NyikosDowker.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp1 := @_imp_gen1 (NyikosDowker.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace :
            LocallyRelativelyCompactSpace (X))
      have _imp2 := @_imp_gen2 (NyikosDowker.Space h_ax0) inferInstance
      have _fact3 : WeaklyLocallyCompactSpace (NyikosDowker.Space h_ax0) :=
          @instWeaklyLocallyCompactSpaceOfLocallyCompactSpace _ _ (inferInstance :
          LocallyCompactSpace (NyikosDowker.Space h_ax0))
      have _fact4 : ZeroDimensionalSpace (NyikosDowker.Space h_ax0) := inferInstance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablyParacompactSpace (X)) →
          (CountablyMetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyMetacompactSpace (X))
      have _imp0 := @_imp_gen0 (NyikosDowker.Space h_ax0) inferInstance
      have _fact1 : ¬(CountablyMetacompactSpace (NyikosDowker.Space h_ax0)) :=
          by exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10404` under `diamond`. -/
theorem tbe_op_10404 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10404 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (CountablyTightSpace (x)) ∧ (¬ (SeqCompactSpace (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.compactSpace h_ax0
    constructor
    · exact FedorchukSpine.countablyTightSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp1 := @_imp_gen1 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (¬(HasNontrivialConvergentSequence (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence :
            ¬(HasNontrivialConvergentSequence (X)))
      have _imp2 := @_imp_gen2 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (FedorchukSpine.Space h_ax0) < Cardinal.continuum) :=
          Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_lt_c h_ax0
      have _fact5 : SequentiallyDiscreteSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.sequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10568` under `diamond`. -/
theorem tbe_op_10568 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10568 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (SeqCompactSpace (x))) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact IvanovZdSquare.compactSpace
    constructor
    · exact IvanovZdSquare.hereditarilySeparableSpace
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp2 := @_imp_gen2 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
          IvanovZdSquare.not_cardinalityAtMostContinuum
      have _fact5 : ¬(HasNontrivialConvergentSequence (IvanovZdSquare.Space h_ax0)) :=
          IvanovZdSquare.not_hasNontrivialConvergentSequence
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10737` under `diamond`. -/
theorem tbe_op_10737 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10737 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (CoreCompactSpace (x)) ∧ (¬ (RadialSpace (x))) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (CoreCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coreCompactSpace_of_locallyCompactSpace : CoreCompactSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) → (LocallyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace :
            LocallyCompactSpace (X))
      have _imp4 := @_imp_gen4 (Fedorchuk.Space h_ax0) inferInstance
      have _fact5 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      have _fact6 : ZeroDimensionalSpace (Fedorchuk.Space h_ax0) :=
          Fedorchuk.zeroDimensionalSpace
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CountableSetsClosed (X)) →
          (AnticompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableSetsClosed.anticompact : AnticompactSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp4 := @_imp_gen4 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RadialSpace (X)) →
          (RadialMore.Pseudo (X)) := by
        intro X _ h1
        let := h1
        exact (RadialMore.pseudo_radial : RadialMore.Pseudo (X))
      have _imp5 := @_imp_gen5 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp6 := @_imp_gen6 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp7 := @_imp_gen7 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (RadialMore.Pseudo (X)) →
          (SequentiallyDiscreteSpace (X)) → (CountableSetsClosed (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (countableSetsClosed_of_pseudo : CountableSetsClosed (X))
      have _imp9 := @_imp_gen9 (Fedorchuk.Space h_ax0) inferInstance
      have _fact10 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact11 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      have _fact12 : ¬(HasNontrivialConvergentSequence (Fedorchuk.Space h_ax0)) :=
          Fedorchuk.not_hasNontrivialConvergentSequence
      have _fact13 : T2Space (Fedorchuk.Space h_ax0) := Fedorchuk.t2Space
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10833` under `diamond`. -/
theorem tbe_op_10833 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10833 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (LocallyCompactSpace (x)) ∧ (¬ (RadialSpace (x))) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : WeaklyLocallyCompactSpace (X))
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (WeaklyLocallyCompactSpace (X)) → (LocallyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace :
            LocallyCompactSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _fact4 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      have _fact5 : ZeroDimensionalSpace (Fedorchuk.Space h_ax0) :=
          Fedorchuk.zeroDimensionalSpace
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CountableSetsClosed (X)) →
          (AnticompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableSetsClosed.anticompact : AnticompactSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp4 := @_imp_gen4 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RadialSpace (X)) →
          (RadialMore.Pseudo (X)) := by
        intro X _ h1
        let := h1
        exact (RadialMore.pseudo_radial : RadialMore.Pseudo (X))
      have _imp5 := @_imp_gen5 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp6 := @_imp_gen6 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp7 := @_imp_gen7 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (RadialMore.Pseudo (X)) →
          (SequentiallyDiscreteSpace (X)) → (CountableSetsClosed (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (countableSetsClosed_of_pseudo : CountableSetsClosed (X))
      have _imp9 := @_imp_gen9 (Fedorchuk.Space h_ax0) inferInstance
      have _fact10 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact11 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      have _fact12 : ¬(HasNontrivialConvergentSequence (Fedorchuk.Space h_ax0)) :=
          Fedorchuk.not_hasNontrivialConvergentSequence
      have _fact13 : T2Space (Fedorchuk.Space h_ax0) := Fedorchuk.t2Space
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-10977` under `diamond`. -/
theorem tbe_op_10977 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier10977 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyCompactSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (SeqCompactSpace (x))) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact1 : CompactSpace (IvanovZdSquare.Space h_ax0) := IvanovZdSquare.compactSpace
      grind
    constructor
    · exact IvanovZdSquare.hereditarilySeparableSpace
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp2 := @_imp_gen2 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
          IvanovZdSquare.not_cardinalityAtMostContinuum
      have _fact5 : ¬(HasNontrivialConvergentSequence (IvanovZdSquare.Space h_ax0)) :=
          IvanovZdSquare.not_hasNontrivialConvergentSequence
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-11125` under `diamond`. -/
theorem tbe_op_11125 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier11125 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (ScatteredSpace (x)) ∧ (¬ (SubmetrizableSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SubmetrizableSpace (X)) →
          (IsGδ (Set.diagonal (X))) := by
        intro X _ h1
        let := h1
        exact (gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal (X)))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (IsGδ (Set.diagonal (X))) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (SatG.compact_of_countablyCompact_gdelta_diagonal h2 : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-1339` under `diamond`. -/
theorem tbe_op_1339 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.ChZfcBoundary01NotSeqCompactAndNotBetaNat := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (¬ (SeqCompactSpace (x))) ∧ (¬ (ContainsBetaNat (x))) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact IvanovZdSquare.compactSpace
    constructor
    · exact IvanovZdSquare.t2Space
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp2 := @_imp_gen2 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
          IvanovZdSquare.not_cardinalityAtMostContinuum
      have _fact5 : ¬(HasNontrivialConvergentSequence (IvanovZdSquare.Space h_ax0)) :=
          IvanovZdSquare.not_hasNontrivialConvergentSequence
      grind
    · exact IvanovZdSquare.not_containsBetaNat
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-1341` under `diamond`. -/
theorem tbe_op_1341 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.ChZfcBoundary03NotRadialAndT5 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (¬ (RadialSpace (x))) ∧ (CompletelyNormalSpace (x)) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.compactSpace
    constructor
    · exact Fedorchuk.t2Space
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CountableSetsClosed (X)) →
          (AnticompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableSetsClosed.anticompact : AnticompactSpace (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp4 := @_imp_gen4 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RadialSpace (X)) →
          (RadialMore.Pseudo (X)) := by
        intro X _ h1
        let := h1
        exact (RadialMore.pseudo_radial : RadialMore.Pseudo (X))
      have _imp5 := @_imp_gen5 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp6 := @_imp_gen6 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp7 := @_imp_gen7 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp8 := @_imp_gen8 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (RadialMore.Pseudo (X)) →
          (SequentiallyDiscreteSpace (X)) → (CountableSetsClosed (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (countableSetsClosed_of_pseudo : CountableSetsClosed (X))
      have _imp9 := @_imp_gen9 (Fedorchuk.Space h_ax0) inferInstance
      have _fact10 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact11 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      have _fact12 : ¬(HasNontrivialConvergentSequence (Fedorchuk.Space h_ax0)) :=
          Fedorchuk.not_hasNontrivialConvergentSequence
      have _fact13 : T2Space (Fedorchuk.Space h_ax0) := Fedorchuk.t2Space
      grind
    · exact Fedorchuk.completelyNormalSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-1343` under `diamond`. -/
theorem tbe_op_1343 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.ChZfcBoundary05NotSeqCompactAndT5 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (¬ (SeqCompactSpace (x))) ∧ (CompletelyNormalSpace (x)) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.compactSpace
    constructor
    · exact Fedorchuk.t2Space
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) < Cardinal.continuum) → (Cardinal.mk (X) ≤ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityLessThanContinuum_le h1 : Cardinal.mk (X) ≤
            Cardinal.continuum)
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (¬(Finite (X))) → (HasNontrivialConvergentSequence (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2 :
            HasNontrivialConvergentSequence (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact5 : ¬(HasNontrivialConvergentSequence (Fedorchuk.Space h_ax0)) :=
          Fedorchuk.not_hasNontrivialConvergentSequence
      grind
    · exact Fedorchuk.completelyNormalSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-2132` under `diamond`. -/
theorem tbe_op_2132 (h_ax : OrdinalCombinatorics.Diamond) :
  PearlTopologyProceedings2.NyikosSurveyAHausdorffCountablyCompactHereditarilySeparableNonCompactZfc
      := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (T2Space (x)) ∧
      (CountablyCompactSpace (x)) ∧ (HereditarilySeparableSpace (x)) ∧
      (¬ (CompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact1 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (∀ s : Set (X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
        intro X _ h1
        let := h1
        exact (limitPointCompact_of_countablyCompactSpace : ∀ s : Set (X), s.Infinite →
            ∃ x, AccPt x (𝓟 s))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (∀ s : Set (X), s.Infinite →
          ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
        intro X _ h1
        exact (countableExtent_of_limitPointCompact h1 : ∀ s : Set (X), ¬ s.Countable →
            ∃ x, AccPt x (𝓟 s))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (ScatteredSpace (X)) →
          (CountableSpread (X)) → (HereditarilySeparableSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Cardinals.Standard.hereditarilySeparable_of_scattered :
            HereditarilySeparableSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (∀ s : Set (X), ¬ s.Countable →
          ∃ x, AccPt x (𝓟 s)) → (T1Space (X)) → (GDeltaSpace (X)) → (CountableSpread (X)) := by
        intro X _ h1 h2 h3
        let := h2
        let := h3
        exact (GDeltaSpace.countableSpread h1 : CountableSpread (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact8 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact9 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact10 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact11 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) → (R0Space (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact10 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact11 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact12 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact13 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4523` under `diamond`. -/
theorem tbe_op_4523 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.ChFrontier03NotCountTightAndNotConvSeqAndNotBetaNat := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (¬ (CountablyTightSpace (x))) ∧ (¬ (HasNontrivialConvergentSequence (x))) ∧
      (¬ (ContainsBetaNat (x))) := by
    refine ⟨EfimovNonTightSepZd.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact EfimovNonTightSepZd.compactSpace
    constructor
    · exact EfimovNonTightSepZd.t2Space
    constructor
    · exact EfimovNonTightSepZd.not_countablyTightSpace
    constructor
    · exact EfimovNonTightSepZd.not_hasNontrivialConvergentSequence
    · exact EfimovNonTightSepZd.not_containsBetaNat
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5003` under `diamond`. -/
theorem tbe_op_5003 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (¬ (Cardinal.mk (x) ≤ Cardinal.continuum)) ∧
      (CompactSpace (x)) ∧ (¬ (ContainsBetaNat (x))) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (T2Space (x)) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact IvanovZdSquare.not_cardinalityAtMostContinuum
    constructor
    · exact IvanovZdSquare.compactSpace
    constructor
    · exact IvanovZdSquare.not_containsBetaNat
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (ccc_of_countableSpread : ∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
            S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact2 : HereditarilySeparableSpace (IvanovZdSquare.Space h_ax0) :=
          IvanovZdSquare.hereditarilySeparableSpace
      grind
    · exact IvanovZdSquare.t2Space
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5182` under `diamond`. -/
theorem tbe_op_5182 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.OtherPropertiesRowMUA4x041CompletelyRegularAndTotallyDisconnectedAndNotZeH267D00
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (CountablyCompactSpace (x)) ∧ (TotallyDisconnectedSpace (x)) ∧
      (¬ (ZeroDimensionalSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) → (R0Space (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact5 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact1 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact1 : TotallySeparatedSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      grind
    · exact Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-6834` under `diamond`. -/
theorem tbe_op_6834 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier6834 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (FunctionallyHausdorffSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (RealcompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (FunctionallyHausdorffSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : FunctionallyHausdorffSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact1 : TotallySeparatedSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      grind
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (DieudonneCompleteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dieudonneComplete_of_realcompact : DieudonneCompleteSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (DieudonneCompleteSpace (X)) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatV2.compactSpace_of_countablyCompact_dieudonneComplete : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7112` under `diamond`. -/
theorem tbe_op_7112 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7112 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (SequentiallyDiscreteSpace (x)) ∧
      (¬ (AnticompactSpace (x))) ∧ (¬ (ContainsBetaNat (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.sequentiallyDiscreteSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp1 := @_imp_gen1 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp2 := @_imp_gen2 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact3 : ¬(Cardinal.mk (FedorchukSpine.Space h_ax0) < Cardinal.continuum) :=
          Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_lt_c h_ax0
      have _fact4 : CompactSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.compactSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CountablyTightSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_countablyTight : ¬(CountablyTightSpace
            (X)))
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.countablyTightSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7214` under `diamond`. -/
theorem tbe_op_7214 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7214 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (¬ (AnticompactSpace (x))) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (HasNontrivialConvergentSequence (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp1 := @_imp_gen1 (FedorchukSpine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp2 := @_imp_gen2 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact3 : ¬(Cardinal.mk (FedorchukSpine.Space h_ax0) < Cardinal.continuum) :=
          Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_lt_c h_ax0
      have _fact4 : CompactSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.compactSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CountablyTightSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_countablyTight : ¬(CountablyTightSpace
            (X)))
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.countablyTightSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (¬(HasNontrivialConvergentSequence (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence :
            ¬(HasNontrivialConvergentSequence (X)))
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact1 : SequentiallyDiscreteSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.sequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7242` under `diamond`. -/
theorem tbe_op_7242 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7242 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (SequentiallyDiscreteSpace (x)) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (KCSquare (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.sequentiallyDiscreteSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CountablyTightSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_countablyTight : ¬(CountablyTightSpace
            (X)))
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.countablyTightSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (KCSquare (X)) → (T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (t2Space_of_compactSpace_of_kcSquare : T2Space (X))
      have _imp0 := @_imp_gen0 (FedorchukSpine.Space h_ax0) inferInstance
      have _fact1 : CompactSpace (FedorchukSpine.Space h_ax0) :=
          FedorchukSpine.compactSpace h_ax0
      have _fact2 : ¬(T2Space (FedorchukSpine.Space h_ax0)) := FedorchukSpine.not_t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7258` under `diamond`. -/
theorem tbe_op_7258 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7258 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (SequentiallyDiscreteSpace (x)) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (KCSpace (x))) := by
    refine ⟨DoubleFedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact DoubleFedorchuk.sequentiallyDiscreteSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CountablyTightSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_countablyTight : ¬(CountablyTightSpace
            (X)))
      have _imp0 := @_imp_gen0 (DoubleFedorchuk.Space h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (DoubleFedorchuk.Space h_ax0) :=
          DoubleFedorchuk.countablyTightSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (KCSpace (X)) →
          (CoherentSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coherentSpace_of_kcSpace : CoherentSpace (X))
      have _imp0 := @_imp_gen0 (DoubleFedorchuk.Space h_ax0) inferInstance
      have _fact1 : ¬(CoherentSpace (DoubleFedorchuk.Space h_ax0)) :=
          DoubleFedorchuk.not_coherentSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7270` under `diamond`. -/
theorem tbe_op_7270 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7270 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TotallyPathDisconnectedSpace (x)) ∧ (¬ (RealcompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallyDisconnectedSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyPathDisconnectedSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact2 : TotallySeparatedSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (DieudonneCompleteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dieudonneComplete_of_realcompact : DieudonneCompleteSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (DieudonneCompleteSpace (X)) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatV2.compactSpace_of_countablyCompact_dieudonneComplete : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7278` under `diamond`. -/
theorem tbe_op_7278 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7278 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TotallyDisconnectedSpace (x)) ∧ (¬ (RealcompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact1 : TotallySeparatedSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (DieudonneCompleteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dieudonneComplete_of_realcompact : DieudonneCompleteSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (DieudonneCompleteSpace (X)) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatV2.compactSpace_of_countablyCompact_dieudonneComplete : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7285` under `diamond`. -/
theorem tbe_op_7285 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7285 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (ScatteredSpace (x)) ∧ (¬ (RealcompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (DieudonneCompleteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dieudonneComplete_of_realcompact : DieudonneCompleteSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (DieudonneCompleteSpace (X)) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatV2.compactSpace_of_countablyCompact_dieudonneComplete : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7287` under `diamond`. -/
theorem tbe_op_7287 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7287 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TotallySeparatedSpace (x)) ∧ (¬ (RealcompactSpace (x))) := by
    refine ⟨Conj3ScatteredNormalZD.SpaceTS h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp1 := @_imp_gen1 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp2 := @_imp_gen2 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (DieudonneCompleteSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dieudonneComplete_of_realcompact : DieudonneCompleteSpace (X))
      have _imp5 := @_imp_gen5 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SeqCompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp6 := @_imp_gen6 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (CompactTests.KOneHausdorff (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.t2_k1h : CompactTests.KOneHausdorff (X))
      have _imp7 := @_imp_gen7 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (StronglyZeroDimensionalSpace (X)) → (ZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace (X))
      have _imp8 := @_imp_gen8 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (DieudonneCompleteSpace (X)) → (CompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatV2.compactSpace_of_countablyCompact_dieudonneComplete : CompactSpace (X))
      have _imp9 := @_imp_gen9 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.KOneHausdorff (X)) → (CompactTests.KOmega true (X)) := by
        intro X _ h1 h2
        let := h2
        exact (CompactTests.omega_strong h1 : CompactTests.KOmega true (X))
      have _imp10 := @_imp_gen10 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega true (X)) →
          (ScatteredSpace (X)) → (StronglyZeroDimensionalSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T774 _ _ h1 inferInstance
            hn) : StronglyZeroDimensionalSpace (X))
      have _imp11 := @_imp_gen11 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _imp_gen12 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (R0Space (X)) → (CompletelyRegularSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.instCompletelyRegularSpace X _ h1 h2
      have _imp12 := @_imp_gen12 (Conj3ScatteredNormalZD.SpaceTS h_ax0) inferInstance
      have _fact13 : PerfectlyNormalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          inferInstance
      have _fact14 : ScatteredSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact15 : SeqCompactSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0) :=
          MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace h_ax0
      have _fact16 : T2Space (Conj3ScatteredNormalZD.SpaceTS h_ax0) := inferInstance
      have _fact17 : ¬(ZeroDimensionalSpace (Conj3ScatteredNormalZD.SpaceTS h_ax0)) :=
          Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace h_ax0
      grind
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA
