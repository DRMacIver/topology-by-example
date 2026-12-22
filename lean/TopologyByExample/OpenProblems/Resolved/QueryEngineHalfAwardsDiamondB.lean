/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.LeafBundle001
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsDiamondB`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 25 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondB
/-- Half-award (`consistent`) for `TBE-OP-7304` under `diamond`. -/
theorem tbe_op_7304 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7304 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyTightSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (AnticompactSpace (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.countablyTightSpace h_ax0
    constructor
    · exact FedorchukSpine.sequentiallyDiscreteSpace h_ax0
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
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7309` under `diamond`. -/
theorem tbe_op_7309 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7309 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyTightSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (KCSquare (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.countablyTightSpace h_ax0
    constructor
    · exact FedorchukSpine.sequentiallyDiscreteSpace h_ax0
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

/-- Half-award (`consistent`) for `TBE-OP-7445` under `diamond`. -/
theorem tbe_op_7445 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7445 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyTightSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (CoherentSpace (x))) := by
    refine ⟨DoubleFedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact DoubleFedorchuk.countablyTightSpace h_ax0
    constructor
    · exact DoubleFedorchuk.sequentiallyDiscreteSpace h_ax0
    · exact DoubleFedorchuk.not_coherentSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7447` under `diamond`. -/
theorem tbe_op_7447 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7447 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyTightSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (KCSpace (x))) := by
    refine ⟨DoubleFedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact DoubleFedorchuk.countablyTightSpace h_ax0
    constructor
    · exact DoubleFedorchuk.sequentiallyDiscreteSpace h_ax0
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

/-- Half-award (`consistent`) for `TBE-OP-7708` under `diamond`. -/
theorem tbe_op_7708 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7708 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp0 := @_imp_gen0 (NyikosDowker.Space h_ax0) inferInstance
      have _fact1 : ZeroDimensionalSpace (NyikosDowker.Space h_ax0) := inferInstance
      grind
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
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

/-- Half-award (`consistent`) for `TBE-OP-7834` under `diamond`. -/
theorem tbe_op_7834 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7834 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (CountablyMetacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp0 := @_imp_gen0 (NyikosDowker.Space h_ax0) inferInstance
      have _fact1 : ZeroDimensionalSpace (NyikosDowker.Space h_ax0) := inferInstance
      grind
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
    · exact by exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7853` under `diamond`. -/
theorem tbe_op_7853 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7853 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (ZeroDimensionalSpace (x))) := by
    refine ⟨FedorchukStalkDupFull.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukStalkDupFull.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (FedorchukStalkDupFull.Space h_ax0)) :=
          FedorchukStalkDupFull.not_hasNontrivialConvergentSequence
      have _fact4 : T2Space (FedorchukStalkDupFull.Space h_ax0) :=
          FedorchukStalkDupFull.t2Space
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ArtinianSpace (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (ArtinianSpace.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (ccc_of_countableSpread : ∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
            S.PairwiseDisjoint id → S.Countable)
      have _imp1 := @_imp_gen1 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
          (Finite (TopologicalSpace.Opens (X))) → (ArtinianSpace (X)) := by
        intro X _ h1
        exact (FiniteOpens.artinian h1 : ArtinianSpace (X))
      have _imp2 := @_imp_gen2 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp3 := @_imp_gen3 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (IndiscreteTopology (X)) →
          (Finite (TopologicalSpace.Opens (X))) := by
        intro X _ h1
        let := h1
        exact (FiniteOpens.of_indiscrete : Finite (TopologicalSpace.Opens (X)))
      have _imp4 := @_imp_gen4 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (ZeroDimensionalSpace (X)) → (IndiscreteTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (indiscreteTopology_of_preconnectedSpace : IndiscreteTopology (X))
      have _imp5 := @_imp_gen5 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact6 : PreconnectedSpace (FedorchukStalkDupFull.Space h_ax0) :=
          FedorchukStalkDupFull.preconnectedSpace
      have _fact7 : ¬(∀ S : Set (Set (FedorchukStalkDupFull.Space h_ax0)), (∀ s ∈ S, IsOpen s ∧
          s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := FedorchukStalkDupFull.not_ccc
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7862` under `diamond`. -/
theorem tbe_op_7862 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7862 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (SequentiallyDiscreteSpace (x)) ∧
      (¬ (CoherentSpace (x))) ∧ (¬ (ContainsBetaNat (x))) := by
    refine ⟨DoubleFedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact DoubleFedorchuk.sequentiallyDiscreteSpace h_ax0
    constructor
    · exact DoubleFedorchuk.not_coherentSpace h_ax0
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
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7876` under `diamond`. -/
theorem tbe_op_7876 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7876 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (SequentiallyDiscreteSpace (x)) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (WellFilteredSpace (x))) := by
    refine ⟨AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0), inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (SequentiallyDiscreteSpace (AlexandroffDuplicate X)) ↔ ((SequentiallyDiscreteSpace
          (X))) := by
        intro X _
        exact AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
      have _tr0 := @_tr_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact1 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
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
      have _imp0 :=
          @_imp_gen0 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X],
          (CountablyTightSpace (AlexandroffDuplicate X)) ↔ ((CountablyTightSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.tightness_iff
      have _tr1 := @_tr_gen1 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact2 : CountablyTightSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coCountablyTightSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (4 ≤ Cardinal.mk (X)) →
          (3 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk (X))
      have _imp0 := @_imp_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (3 ≤ Cardinal.mk (X)) →
          (¬(Subsingleton (X))) := by
        intro X _ h1
        exact (SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton (X)))
      have _imp1 := @_imp_gen1 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp3 := @_imp_gen3 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (¬(Finite (X))) →
          (4 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk (X))
      have _imp4 := @_imp_gen4 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SequentiallyDiscreteSpace.totallyPathDisconnectedSpace :
            TotallyPathDisconnectedSpace (X))
      have _imp5 := @_imp_gen5 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp6 := @_imp_gen6 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (PreirreducibleSpace (X)) →
          (T1Space (X)) → (SoberSpace (X)) → (Subsingleton (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (subsingleton_of_hyperconnected_t1_sober : Subsingleton (X))
      have _imp7 := @_imp_gen7 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SequentiallyDiscreteSpace.totallyPathDisconnectedSpace :
            TotallyPathDisconnectedSpace (X))
      have _imp8 :=
          @_imp_gen8 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (T0Space (X)) := by
        intro X _ h1
        exact @T1Space.t0Space X _ h1
      have _imp9 :=
          @_imp_gen9 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp10 :=
          @_imp_gen10 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (T0Space (X)) →
          (WellFilteredSpace (X)) → (LocallyCompactSpace (X)) → (SoberSpace (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (soberSpace_of_wellFiltered_of_locallyCompact : SoberSpace (X))
      have _imp11 :=
          @_imp_gen11 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _tr_gen12 : ∀ (X : Type _) [TopologicalSpace X],
          (LocallyCompactSpace (AlexandroffDuplicate X)) ↔ ((LocallyCompactSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.locallyCompactSpace_iff
      have _tr12 := @_tr_gen12 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _tr_gen13 : ∀ (X : Type _) [TopologicalSpace X],
          ((SoberSpace (AlexandroffDuplicate X)) → (SoberSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.reflectSoberSpace
      have _tr13 := @_tr_gen13 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _tr_gen14 : ∀ (X : Type _) [TopologicalSpace X],
          (SequentiallyDiscreteSpace (AlexandroffDuplicate X)) ↔ ((SequentiallyDiscreteSpace
          (X))) := by
        intro X _
        exact AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
      have _tr14 := @_tr_gen14 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact15 : ¬(Cardinal.mk (PuncturedFedorchuk.CoSpace h_ax0) < Cardinal.continuum) :=
          PuncturedFedorchuk.coNot_cardinality_less_than_continuum h_ax0
      have _fact16 : PreirreducibleSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coPreirreducibleSpace h_ax0
      have _fact17 : LocallyCompactSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coLocallyCompactSpace h_ax0
      have _fact18 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7879` under `diamond`. -/
theorem tbe_op_7879 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7879 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (TotallySeparatedSpace (x))) := by
    refine ⟨FedorchukStalkDupFull.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukStalkDupFull.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (FedorchukStalkDupFull.Space h_ax0)) :=
          FedorchukStalkDupFull.not_hasNontrivialConvergentSequence
      have _fact4 : T2Space (FedorchukStalkDupFull.Space h_ax0) :=
          FedorchukStalkDupFull.t2Space
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallyDisconnectedSpace (X)) →
          (HasCountableDispersionSet (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : HasCountableDispersionSet (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (TotallySeparatedSpace (X)) →
          (TotallyDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : TotallyDisconnectedSpace (X))
      have _imp1 := @_imp_gen1 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact2 : ¬(HasCountableDispersionSet (FedorchukStalkDupFull.Space h_ax0)) :=
          MediumCluster6MainClosures.fedorchukStalkDupFull_not_hasCountableDispersionSet h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7939` under `diamond`. -/
theorem tbe_op_7939 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7939 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
    constructor
    · exact inferInstance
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

/-- Half-award (`consistent`) for `TBE-OP-7997` under `diamond`. -/
theorem tbe_op_7997 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier7997 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CountablyTightSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (WellFilteredSpace (x))) := by
    refine ⟨AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0), inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (CountablyTightSpace (AlexandroffDuplicate X)) ↔ ((CountablyTightSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.tightness_iff
      have _tr0 := @_tr_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coCountablyTightSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (SequentiallyDiscreteSpace (AlexandroffDuplicate X)) ↔ ((SequentiallyDiscreteSpace
          (X))) := by
        intro X _
        exact AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
      have _tr0 := @_tr_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact1 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (4 ≤ Cardinal.mk (X)) →
          (3 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk (X))
      have _imp0 := @_imp_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (3 ≤ Cardinal.mk (X)) →
          (¬(Subsingleton (X))) := by
        intro X _ h1
        exact (SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton (X)))
      have _imp1 := @_imp_gen1 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp3 := @_imp_gen3 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (¬(Finite (X))) →
          (4 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk (X))
      have _imp4 := @_imp_gen4 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SequentiallyDiscreteSpace.totallyPathDisconnectedSpace :
            TotallyPathDisconnectedSpace (X))
      have _imp5 := @_imp_gen5 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp6 := @_imp_gen6 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (PreirreducibleSpace (X)) →
          (T1Space (X)) → (SoberSpace (X)) → (Subsingleton (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (subsingleton_of_hyperconnected_t1_sober : Subsingleton (X))
      have _imp7 := @_imp_gen7 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SequentiallyDiscreteSpace.totallyPathDisconnectedSpace :
            TotallyPathDisconnectedSpace (X))
      have _imp8 :=
          @_imp_gen8 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (T0Space (X)) := by
        intro X _ h1
        exact @T1Space.t0Space X _ h1
      have _imp9 :=
          @_imp_gen9 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp10 :=
          @_imp_gen10 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _imp_gen11 : ∀ (X : Type _) [TopologicalSpace X], (T0Space (X)) →
          (WellFilteredSpace (X)) → (LocallyCompactSpace (X)) → (SoberSpace (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (soberSpace_of_wellFiltered_of_locallyCompact : SoberSpace (X))
      have _imp11 :=
          @_imp_gen11 (AlexandroffDuplicate (PuncturedFedorchuk.CoSpace h_ax0)) inferInstance
      have _tr_gen12 : ∀ (X : Type _) [TopologicalSpace X],
          (LocallyCompactSpace (AlexandroffDuplicate X)) ↔ ((LocallyCompactSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.locallyCompactSpace_iff
      have _tr12 := @_tr_gen12 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _tr_gen13 : ∀ (X : Type _) [TopologicalSpace X],
          ((SoberSpace (AlexandroffDuplicate X)) → (SoberSpace (X))) := by
        intro X _
        exact AlexandroffDuplicate.reflectSoberSpace
      have _tr13 := @_tr_gen13 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _tr_gen14 : ∀ (X : Type _) [TopologicalSpace X],
          (SequentiallyDiscreteSpace (AlexandroffDuplicate X)) ↔ ((SequentiallyDiscreteSpace
          (X))) := by
        intro X _
        exact AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
      have _tr14 := @_tr_gen14 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact15 : ¬(Cardinal.mk (PuncturedFedorchuk.CoSpace h_ax0) < Cardinal.continuum) :=
          PuncturedFedorchuk.coNot_cardinality_less_than_continuum h_ax0
      have _fact16 : PreirreducibleSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coPreirreducibleSpace h_ax0
      have _fact17 : LocallyCompactSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coLocallyCompactSpace h_ax0
      have _fact18 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8073` under `diamond`. -/
theorem tbe_op_8073 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8073 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (TotallyDisconnectedSpace (x))) := by
    refine ⟨FedorchukStalkDupFull.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukStalkDupFull.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (FedorchukStalkDupFull.Space h_ax0)) :=
          FedorchukStalkDupFull.not_hasNontrivialConvergentSequence
      have _fact4 : T2Space (FedorchukStalkDupFull.Space h_ax0) :=
          FedorchukStalkDupFull.t2Space
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (TotallyDisconnectedSpace (X)) →
          (HasCountableDispersionSet (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : HasCountableDispersionSet (X))
      have _imp0 := @_imp_gen0 (FedorchukStalkDupFull.Space h_ax0) inferInstance
      have _fact1 : ¬(HasCountableDispersionSet (FedorchukStalkDupFull.Space h_ax0)) :=
          MediumCluster6MainClosures.fedorchukStalkDupFull_not_hasCountableDispersionSet h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8081` under `diamond`. -/
theorem tbe_op_8081 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8081 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (CountablyMetacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
    constructor
    · exact inferInstance
    · exact by exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8153` under `diamond`. -/
theorem tbe_op_8153 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8153 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (¬ (CoherentSpace (x))) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (HasNontrivialConvergentSequence (x))) := by
    refine ⟨DoubleFedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact DoubleFedorchuk.not_coherentSpace h_ax0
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
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (¬(HasNontrivialConvergentSequence (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence :
            ¬(HasNontrivialConvergentSequence (X)))
      have _imp0 := @_imp_gen0 (DoubleFedorchuk.Space h_ax0) inferInstance
      have _fact1 : SequentiallyDiscreteSpace (DoubleFedorchuk.Space h_ax0) :=
          DoubleFedorchuk.sequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8159` under `diamond`. -/
theorem tbe_op_8159 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8159 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (¬ (ContainsBetaNat (x))) ∧
      (¬ (HasNontrivialConvergentSequence (x))) ∧ (¬ (WellFilteredSpace (x))) := by
    refine ⟨PuncturedFedorchuk.CoSpace h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CountablyTightSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_countablyTight : ¬(CountablyTightSpace
            (X)))
      have _imp0 := @_imp_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact1 : CountablyTightSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coCountablyTightSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (¬(HasNontrivialConvergentSequence (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence :
            ¬(HasNontrivialConvergentSequence (X)))
      have _imp0 := @_imp_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact1 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (4 ≤ Cardinal.mk (X)) →
          (3 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk (X))
      have _imp0 := @_imp_gen0 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (3 ≤ Cardinal.mk (X)) →
          (¬(Subsingleton (X))) := by
        intro X _ h1
        exact (SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton (X)))
      have _imp1 := @_imp_gen1 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (Countable (X)) →
          (Cardinal.mk (X) < Cardinal.continuum) := by
        intro X _ h1
        let := h1
        exact (countable_cardinalityLessThanContinuum : Cardinal.mk (X) < Cardinal.continuum)
      have _imp2 := @_imp_gen2 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (Finite (X)) →
          (Countable (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : Countable (X))
      have _imp3 := @_imp_gen3 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (¬(Finite (X))) →
          (4 ≤ Cardinal.mk (X)) := by
        intro X _ h1
        exact (SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk (X))
      have _imp4 := @_imp_gen4 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (CoreCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coreCompactSpace_of_locallyCompactSpace : CoreCompactSpace (X))
      have _imp5 := @_imp_gen5 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SequentiallyDiscreteSpace (X)) →
          (TotallyPathDisconnectedSpace (X)) := by
        intro X _ h1
        let := h1
        exact (SequentiallyDiscreteSpace.totallyPathDisconnectedSpace :
            TotallyPathDisconnectedSpace (X))
      have _imp6 := @_imp_gen6 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (T0Space (X)) := by
        intro X _ h1
        exact @T1Space.t0Space X _ h1
      have _imp7 := @_imp_gen7 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp8 := @_imp_gen8 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (PreirreducibleSpace (X)) →
          (T1Space (X)) → (SoberSpace (X)) → (Subsingleton (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (subsingleton_of_hyperconnected_t1_sober : Subsingleton (X))
      have _imp9 := @_imp_gen9 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (T0Space (X)) →
          (WellFilteredSpace (X)) → (CoreCompactSpace (X)) → (SoberSpace (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        let := h3
        exact (soberSpace_of_wellFiltered_of_coreCompact : SoberSpace (X))
      have _imp10 := @_imp_gen10 (PuncturedFedorchuk.CoSpace h_ax0) inferInstance
      have _fact11 : ¬(Cardinal.mk (PuncturedFedorchuk.CoSpace h_ax0) < Cardinal.continuum) :=
          PuncturedFedorchuk.coNot_cardinality_less_than_continuum h_ax0
      have _fact12 : PreirreducibleSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coPreirreducibleSpace h_ax0
      have _fact13 : LocallyCompactSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coLocallyCompactSpace h_ax0
      have _fact14 : SequentiallyDiscreteSpace (PuncturedFedorchuk.CoSpace h_ax0) :=
          PuncturedFedorchuk.coSequentiallyDiscreteSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8208` under `diamond`. -/
theorem tbe_op_8208 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8208 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (¬ (AnticompactSpace (x))) ∧ (¬ (HasNontrivialConvergentSequence (x))) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact IvanovZdSquare.hereditarilySeparableSpace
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
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp3 := @_imp_gen3 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
          IvanovZdSquare.not_cardinalityAtMostContinuum
      have _fact5 : CompactSpace (IvanovZdSquare.Space h_ax0) := IvanovZdSquare.compactSpace
      grind
    · exact IvanovZdSquare.not_hasNontrivialConvergentSequence
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8252` under `diamond`. -/
theorem tbe_op_8252 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8252 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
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
      have _fact2 : ZeroDimensionalSpace (NyikosDowker.Space h_ax0) := inferInstance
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

/-- Half-award (`consistent`) for `TBE-OP-8407` under `diamond`. -/
theorem tbe_op_8407 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8407 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (CountablyMetacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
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
      have _fact2 : ZeroDimensionalSpace (NyikosDowker.Space h_ax0) := inferInstance
      grind
    · exact by exact NyikosDowker.physical_not_countablyMetacompactSpace _ _
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8424` under `diamond`. -/
theorem tbe_op_8424 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8424 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (AnticompactSpace (x))) := by
    refine ⟨IvanovZdSquare.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact IvanovZdSquare.hereditarilySeparableSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (IvanovZdSquare.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (IvanovZdSquare.Space h_ax0)) :=
          IvanovZdSquare.not_hasNontrivialConvergentSequence
      have _fact4 : T2Space (IvanovZdSquare.Space h_ax0) := IvanovZdSquare.t2Space
      grind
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
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp3 := @_imp_gen3 (IvanovZdSquare.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (IvanovZdSquare.Space h_ax0) ≤ Cardinal.continuum) :=
          IvanovZdSquare.not_cardinalityAtMostContinuum
      have _fact5 : CompactSpace (IvanovZdSquare.Space h_ax0) := IvanovZdSquare.compactSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8693` under `diamond`. -/
theorem tbe_op_8693 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8693 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (SequentiallyDiscreteSpace (x)) ∧ (¬ (AnticompactSpace (x))) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.completelyNormalSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp1 := @_imp_gen1 (Fedorchuk.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) →
          (¬(HasNontrivialConvergentSequence (X))) → (SequentiallyDiscreteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        exact (CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
            : SequentiallyDiscreteSpace (X))
      have _imp2 := @_imp_gen2 (Fedorchuk.Space h_ax0) inferInstance
      have _fact3 : ¬(HasNontrivialConvergentSequence (Fedorchuk.Space h_ax0)) :=
          Fedorchuk.not_hasNontrivialConvergentSequence
      have _fact4 : T2Space (Fedorchuk.Space h_ax0) := Fedorchuk.t2Space
      grind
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
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact5 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8721` under `diamond`. -/
theorem tbe_op_8721 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8721 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (¬ (ContainsBetaNat (x))) ∧ (¬ (SeqCompactSpace (x))) := by
    refine ⟨FedorchukSpine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact FedorchukSpine.compactSpace h_ax0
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

/-- Half-award (`consistent`) for `TBE-OP-9572` under `diamond`. -/
theorem tbe_op_9572 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier9572 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (¬ (AnticompactSpace (x))) ∧ (¬ (HasNontrivialConvergentSequence (x))) := by
    refine ⟨Fedorchuk.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact Fedorchuk.completelyNormalSpace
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
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (AnticompactSpace (X)) →
          (CompactSpace (X)) → (Finite (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (AnticompactSpace.finite : Finite (X))
      have _imp3 := @_imp_gen3 (Fedorchuk.Space h_ax0) inferInstance
      have _fact4 : ¬(Cardinal.mk (Fedorchuk.Space h_ax0) ≤ Cardinal.continuum) :=
          Fedorchuk.not_cardinalityAtMostContinuum
      have _fact5 : CompactSpace (Fedorchuk.Space h_ax0) := Fedorchuk.compactSpace
      grind
    · exact Fedorchuk.not_hasNontrivialConvergentSequence
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9635` under `diamond`. -/
theorem tbe_op_9635 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier9635 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (CountablyParacompactSpace (x))) := by
    refine ⟨NyikosDowker.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact by exact NyikosDowker.hereditarilySeparable h_ax0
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

/-- Half-award (`consistent`) for `TBE-OP-9723` under `diamond`. -/
theorem tbe_op_9723 (h_ax : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier9723 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (NormalSpace (x)) ∧
      (SubmetrizableSpace (x)) ∧ (¬ (CountablyMetacompactSpace (x))) := by
    refine ⟨LuzinLevels.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact LuzinLevels.normal h_ax0
    constructor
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
    · exact LuzinLevels.not_countablyMetacompact h_ax0
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondB
