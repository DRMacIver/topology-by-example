/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.Order
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.LocalOrder
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.TinyBundle061
public import TopologyByExample.Theorems.TripleCW

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsSouslin`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 14 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsSouslin
/-- Half-award (`consistent_not`) for `TBE-OP-0399` under `binary-souslin-tree`. -/
theorem tbe_op_0399 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    ¬ CompactaAndHomogeneity.RudinLocallyConnectedPerfectCompactumMetrizable := by
  let h_ax0 := h_ax
  have hQ : ¬ (∀ (x : Type) [TopologicalSpace x], ((CompactSpace (x)) ∧ (T2Space (x)) ∧
      (LocallyConnectedSpace (x)) ∧ (PerfectlyNormalSpace (x))) →
      (TopologicalSpace.MetrizableSpace (x))) := by
    classical
    rw [not_forall]; refine ⟨SuslinProductCone.Interval h_ax0, ?_⟩
    rw [not_forall]; refine ⟨inferInstance, ?_⟩
    classical
    rw [not_imp]
    constructor
    · constructor
      · exact inferInstance
      constructor
      · exact inferInstance
      constructor
      · exact inferInstance
      · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableKNetwork (X)) →
          (CountableNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.network : CountableNetwork (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountableNetwork (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableNetwork.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.MetrizableSpace (X)) → (SigmaLocallyFiniteBase (X)) := by
        intro X _ h1
        let := h1
        exact (sigmaLocallyFiniteBase_of_metrizableSpace : SigmaLocallyFiniteBase (X))
      have _imp4 := @_imp_gen4 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp5 := @_imp_gen5 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (SigmaLocallyFiniteBase (X)) → (SecondCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace :
            SecondCountableTopology (X))
      have _imp6 := @_imp_gen6 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact7 : CompactSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact8 : ¬(TopologicalSpace.SeparableSpace (SuslinProductCone.Interval h_ax0)) :=
          by exact SuslinProductCone.interval_not_separable h_ax0
      grind
  intro hP
  exact hQ (fun X _ ⟨hC, hT2, hLC, hPN⟩ => @hP X _ hC hT2 hLC hPN)

/-- Half-award (`consistent`) for `TBE-OP-10084` under `binary-souslin-tree`. -/
theorem tbe_op_10084 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.Curated100Frontier10084 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧
      s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (∃ o : LinearOrder (x), @OrderTopology (x) _ o.toPreorder) ∧
      (¬ (TopologicalSpace.SeparableSpace (x))) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _fact4 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact5 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · exact by exact ⟨inferInstance, inferInstance⟩
    · exact by exact SuslinLine.not_separableSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-11115` under `binary-souslin-tree`. -/
theorem tbe_op_11115 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.Curated100Frontier11115 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (FixedPointProperty (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (SubmetrizableSpace (x))) := by
    refine ⟨SuslinProductCone.Interval h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PreconnectedSpace (X)) →
          (∃ o : CompleteLinearOrder (X),
          @OrderTopology (X) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) →
          (FixedPointProperty (X)) := by
        intro X _ h1 h2
        let := h1
        exact (fixedPointProperty_of_connected_completeLinearlyOrderable h2 :
            FixedPointProperty (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (∃ o : LinearOrder (X), @OrderTopology (X) _ o.toPreorder) → (Nonempty (X)) →
          (∃ o : CompleteLinearOrder (X),
          @OrderTopology (X) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
        intro X _ h1 h2 c1
        let := h1
        let := c1
        exact (exists_completeLinearOrder_of_compactSpace h2 : ∃ o : CompleteLinearOrder (X),
            @OrderTopology (X) inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact2 : CompactSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact3 : PreconnectedSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact4 : ∃ o : LinearOrder (SuslinProductCone.Interval h_ax0),
          @OrderTopology (SuslinProductCone.Interval h_ax0) _ o.toPreorder :=
          by exact CompactHausdorff.compactSuslinInterval_linearlyOrderable h_ax0
      have _cond5 : Nonempty (SuslinProductCone.Interval h_ax0) := inferInstance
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
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableKNetwork (X)) →
          (CountableNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.network : CountableNetwork (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountableNetwork (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableNetwork.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.KOmega false (X)) →
          (CompactTests.Hemicompact (X)) := by
        intro X _ h1
        exact (CompactTests.omega_hemi_of_arbitrary h1 : CompactTests.Hemicompact (X))
      have _imp4 := @_imp_gen4 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (CompactTests.Hemicompact (X)) →
          (SubmetrizableSpace (X)) → (CountableKNetwork (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CountableKNetwork.of_hemicompact_submetrizable : CountableKNetwork (X))
      have _imp5 := @_imp_gen5 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact6 : CompactSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact7 : ¬(TopologicalSpace.SeparableSpace (SuslinProductCone.Interval h_ax0)) :=
          by exact SuslinProductCone.interval_not_separable h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-2949` under `binary-souslin-tree`. -/
theorem tbe_op_2949 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    CardinalInvariantsAndPartitions.TallFirstCountableT5CccNotHereditarilySeparableZfc := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (T2Space (x)) ∧
      (CompletelyNormalSpace (x)) ∧ (FirstCountableTopology (x)) ∧
      ((Cardinals.cellularity (x)) ≤ (Cardinal.aleph0)) ∧
      (¬ (HereditarilySeparableSpace (x))) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (GeneralizedOrderedSpace (X)) →
          (T2Space (X)) := by
        intro X _ h1
        let := h1
        exact (t2_of_go : T2Space (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (GeneralizedOrderedSpace (X)) := by
        intro X _ h1
        exact (generalizedOrdered_of_orderable h1 : GeneralizedOrderedSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _fact2 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (CompletelyNormalSpace (X)) := by
        intro X _ h1
        obtain ⟨o, h⟩ := h1
        exact @OrderTopology.completelyNormalSpace X o _ h
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _fact1 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (GeneralizedOrderedSpace (X)) := by
        intro X _ h1
        exact (generalizedOrdered_of_orderable h1 : GeneralizedOrderedSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp4 := @_imp_gen4 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (GeneralizedOrderedSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) → (FirstCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        exact (GeneralizedOrderedSpace.first_of_ccc h2 : FirstCountableTopology (X))
      have _imp5 := @_imp_gen5 (SuslinLine.Space h_ax0) inferInstance
      have _fact6 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      have _fact7 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact8 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _fact4 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact5 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      have _cb6 := Cardinals.cellularity_eq_aleph0_iff (X := SuslinLine.Space h_ax0)
      have _cb7 := Cardinals.aleph0_le_cellularity (SuslinLine.Space h_ax0)
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _fact1 : ¬(TopologicalSpace.SeparableSpace (SuslinLine.Space h_ax0)) :=
          by exact SuslinLine.not_separableSpace h_ax0
      grind
  obtain ⟨X, tX, hT2, hCN, hFC, hCell, hNotHS⟩ := hQ
  refine ⟨X, tX, hT2, hCN, hFC, ?_, hNotHS⟩
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hOpen, hDisj, rfl⟩
  have hccc := (Cardinals.cellularity_eq_aleph0_iff (X := X)).mp
    (le_antisymm hCell (Cardinals.aleph0_le_cellularity X))
  exact Cardinal.le_aleph0_iff_set_countable.mpr (hccc 𝒰 hOpen hDisj)

/-- Half-award (`consistent`) for `TBE-OP-2981` under `binary-souslin-tree`. -/
theorem tbe_op_2981 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.NyikosSurveyELocallyConnectedLSpaceZfc := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (RegularSpace (x)) ∧ (T1Space (x)) ∧
      (LocallyConnectedSpace (x)) ∧ (HereditarilyLindelofSpace (x)) ∧
      (¬ (TopologicalSpace.SeparableSpace (x))) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (DieudonneCompleteSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (completelyRegular_of_dieudonneComplete : CompletelyRegularSpace (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (R0Space (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.r0 : R0Space (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (CompletelyNormalSpace (X)) := by
        intro X _ h1
        obtain ⟨o, h⟩ := h1
        exact @OrderTopology.completelyNormalSpace X o _ h
      have _imp4 := @_imp_gen4 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (CountablyParacompactSpace (X)) := by
        intro X _ h1
        obtain ⟨o, h⟩ := h1
        let := h
        exact OrderTopology.countablyParacompactSpace
      have _imp5 := @_imp_gen5 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp6 := @_imp_gen6 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp7 := @_imp_gen7 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (FullyT4Space (X)) →
          (R0Space (X)) → (DieudonneCompleteSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatC.dieudonneComplete_of_fullyT4_r0 : DieudonneCompleteSpace (X))
      have _imp8 := @_imp_gen8 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (LindelofSpace (X)) →
          (CountablyParacompactSpace (X)) → (ParacompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace :
            ParacompactSpace (X))
      have _imp9 := @_imp_gen9 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen10 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (ParacompactSpace (X)) → (FullyT4Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (fullyT4Space_of_normalSpace_of_paracompactSpace : FullyT4Space (X))
      have _imp10 := @_imp_gen10 (SuslinLine.Space h_ax0) inferInstance
      have _fact11 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      have _fact12 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact13 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (LocallyOrderableSpace (X)) := by
        intro X _ h1
        exact (LocallyOrderableSpace.of_orderable h1 : LocallyOrderableSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (LocallyHausdorffSpace (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyHausdorffSpace.t1 : T1Space (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyOrderableSpace (X)) →
          (LocallyHausdorffSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyOrderableSpace.locally_hausdorff : LocallyHausdorffSpace (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _fact3 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (PreconnectedSpace (X)) →
          (LocallyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (locallyConnectedSpace_of_exists_linearOrder h1 : LocallyConnectedSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _fact1 : PreconnectedSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact2 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _fact3 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact4 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    · exact by exact SuslinLine.not_separableSpace h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4946` under `binary-souslin-tree`. -/
theorem tbe_op_4946 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.CompactHausdorffFrontierNotSeparableCccNotContainsBetaNat := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (¬ (TopologicalSpace.SeparableSpace (x))) ∧ (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧
      s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬ (ContainsBetaNat (x))) := by
    refine ⟨SuslinCantorCone.ConditionalSpace h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CollectionwiseNormalSpace (X)) →
          (CollectionwiseHausdorffSpace (X)) := by
        intro X _ h1
        let := h1
        exact (collectionwiseHausdorff_of_collectionwise : CollectionwiseHausdorffSpace (X))
      have _imp0 := @_imp_gen0 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp1 := @_imp_gen1 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyNormalSpace (X)) →
          (NormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : NormalSpace (X))
      have _imp2 := @_imp_gen2 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp3 := @_imp_gen3 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X],
          (TotallyPathDisconnectedSpace (X)) → (T1Space (X)) := by
        intro X _ h1
        exact @TotallyPathDisconnectedSpace.t1Space X _ h1
      have _imp5 := @_imp_gen5 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          (CollectionwiseHausdorffSpace (X)) → (T1Space (X)) → (T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CollectionwiseHausdorffSpace.t2Space : T2Space (X))
      have _imp6 := @_imp_gen6 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (NormalSpace (X)) → (CollectionwiseNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (collectionwiseNormal_of_countableSpread : CollectionwiseNormalSpace (X))
      have _imp7 := @_imp_gen7 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (CompactTests.KOmega false (X)) → (CountableSpread (X)) := by
        intro X _ h1 h2
        let := h1
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T122 _ _ hn inferInstance
            h2) : CountableSpread (X))
      have _imp8 := @_imp_gen8 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _fact9 : CompactSpace (SuslinCantorCone.ConditionalSpace h_ax0) := inferInstance
      have _fact10 : PerfectlyNormalSpace (SuslinCantorCone.ConditionalSpace h_ax0) :=
          inferInstance
      have _fact11 : TotallyPathDisconnectedSpace (SuslinCantorCone.ConditionalSpace h_ax0) :=
          SuslinCantorCone.totallyPathDisconnectedSpace _
      grind
    constructor
    · exact SuslinCantorCone.Conditional.not_separableSpace
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (ccc_of_countableSpread : ∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
            S.PairwiseDisjoint id → S.Countable)
      have _imp1 := @_imp_gen1 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp2 := @_imp_gen2 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (CompactTests.KOmega false (X)) → (CountableSpread (X)) := by
        intro X _ h1 h2
        let := h1
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T122 _ _ hn inferInstance
            h2) : CountableSpread (X))
      have _imp3 := @_imp_gen3 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _fact4 : CompactSpace (SuslinCantorCone.ConditionalSpace h_ax0) := inferInstance
      have _fact5 : PerfectlyNormalSpace (SuslinCantorCone.ConditionalSpace h_ax0) :=
          inferInstance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ContainsBetaNat (X)) →
          (¬(CompletelyNormalSpace (X))) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace
            (X)))
      have _imp0 := @_imp_gen0 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp1 := @_imp_gen1 (SuslinCantorCone.ConditionalSpace h_ax0) inferInstance
      have _fact2 : PerfectlyNormalSpace (SuslinCantorCone.ConditionalSpace h_ax0) :=
          inferInstance
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5010` under `binary-souslin-tree`. -/
theorem tbe_op_5010 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.ConnectednessSeparationCoveringRowMUA4x001PerfectlyNormalAndLocallyConnecHD38729
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (LocallyConnectedSpace (x)) ∧ (¬ (LocallyPathConnectedSpace (x))) ∧
      (PerfectlyNormalSpace (x)) := by
    refine ⟨SuslinProductCone.Interval h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CompactTests.KOmega false (X)) := by
        intro X _ h1
        let := h1
        exact (CompactTests.compact_omega : CompactTests.KOmega false (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (LocallyOrderableSpace (X)) := by
        intro X _ h1
        exact (LocallyOrderableSpace.of_orderable h1 : LocallyOrderableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X],
          (LocalHomotopy.LocalContractible ((X))) → (LocallyContractibleSpace ((X))) := by
        intro X _ h1
        exact (LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace ((X)))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (LocallyCountableSpace (X)) → (HereditarilySeparableSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatG.countableSpread_locallyCountable_hereditarilySeparable :
            HereditarilySeparableSpace (X))
      have _imp5 := @_imp_gen5 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (CompactTests.KOmega false (X)) → (CountableSpread (X)) := by
        intro X _ h1 h2
        let := h1
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T122 _ _ hn inferInstance
            h2) : CountableSpread (X))
      have _imp6 := @_imp_gen6 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (LocallyContractibleSpace ((X))) →
          (TotallyPathDisconnectedSpace (X)) → (LocallyCountableSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T339 _ _ h1 hn
            inferInstance) : LocallyCountableSpace (X))
      have _imp7 := @_imp_gen7 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (LocallyOrderableSpace (X)) →
          (LocallyPathConnectedSpace (X)) → (LocalHomotopy.LocalContractible ((X))) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.a5_1 _ _ inferInstance
            inferInstance hn) : LocalHomotopy.LocalContractible ((X)))
      have _imp8 := @_imp_gen8 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact9 : CompactSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact10 : ∃ o : LinearOrder (SuslinProductCone.Interval h_ax0),
          @OrderTopology (SuslinProductCone.Interval h_ax0) _ o.toPreorder :=
          by exact CompactHausdorff.compactSuslinInterval_linearlyOrderable h_ax0
      have _fact11 : PerfectlyNormalSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact12 : ¬(TopologicalSpace.SeparableSpace (SuslinProductCone.Interval h_ax0)) :=
          by exact SuslinProductCone.interval_not_separable h_ax0
      have _fact13 : TotallyPathDisconnectedSpace (SuslinProductCone.Interval h_ax0) :=
          inferInstance
      grind
    · exact inferInstance
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5012` under `binary-souslin-tree`. -/
theorem tbe_op_5012 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (LocallyConnectedSpace (x)) ∧ (¬ (TopologicalSpace.MetrizableSpace (x))) ∧
      (PerfectlyNormalSpace (x)) ∧ (T0Space (x)) := by
    refine ⟨SuslinProductCone.Interval h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (CountablyCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CountablyCompactSpace (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableKNetwork (X)) →
          (CountableNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.network : CountableNetwork (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountableNetwork (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableNetwork.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.MetrizableSpace (X)) → (SigmaLocallyFiniteBase (X)) := by
        intro X _ h1
        let := h1
        exact (sigmaLocallyFiniteBase_of_metrizableSpace : SigmaLocallyFiniteBase (X))
      have _imp4 := @_imp_gen4 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp5 := @_imp_gen5 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (CountablyCompactSpace (X)) →
          (SigmaLocallyFiniteBase (X)) → (SecondCountableTopology (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace :
            SecondCountableTopology (X))
      have _imp6 := @_imp_gen6 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact7 : CompactSpace (SuslinProductCone.Interval h_ax0) := inferInstance
      have _fact8 : ¬(TopologicalSpace.SeparableSpace (SuslinProductCone.Interval h_ax0)) :=
          by exact SuslinProductCone.interval_not_separable h_ax0
      grind
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DSpace (X)) → (T0Space (X)) := by
        intro X _ h1
        let := h1
        exact (t0Space_of_dSpace : T0Space (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (LocallyOrderableSpace (X)) := by
        intro X _ h1
        exact (LocallyOrderableSpace.of_orderable h1 : LocallyOrderableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyHausdorffSpace (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyHausdorffSpace.t1 : T1Space (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (LocallyOrderableSpace (X)) →
          (LocallyHausdorffSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyOrderableSpace.locally_hausdorff : LocallyHausdorffSpace (X))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (DSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dSpace_of_t1Space : DSpace (X))
      have _imp4 := @_imp_gen4 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact5 : ∃ o : LinearOrder (SuslinProductCone.Interval h_ax0),
          @OrderTopology (SuslinProductCone.Interval h_ax0) _ o.toPreorder :=
          by exact CompactHausdorff.compactSuslinInterval_linearlyOrderable h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5181` under `binary-souslin-tree`. -/
theorem tbe_op_5181 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.OtherPropertiesRowMUA4x040PerfectlyNormalAndLocallyConnectedAndNotLocallyH506100
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyConnectedSpace (x)) ∧
      (¬ (LocallyPathConnectedSpace (x))) ∧ (PerfectlyNormalSpace (x)) ∧
      (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (PreconnectedSpace (X)) →
          (LocallyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (locallyConnectedSpace_of_exists_linearOrder h1 : LocallyConnectedSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _fact1 : PreconnectedSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact2 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilyLindelof : CountableSpread (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (LocallyOrderableSpace (X)) := by
        intro X _ h1
        exact (LocallyOrderableSpace.of_orderable h1 : LocallyOrderableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X],
          (LocalHomotopy.LocalContractible ((X))) → (LocallyContractibleSpace ((X))) := by
        intro X _ h1
        exact (LocalHomotopy.lc_of_local h1 : LocallyContractibleSpace ((X)))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp4 := @_imp_gen4 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp5 := @_imp_gen5 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (CountableSpread (X)) →
          (LocallyCountableSpace (X)) → (HereditarilySeparableSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatG.countableSpread_locallyCountable_hereditarilySeparable :
            HereditarilySeparableSpace (X))
      have _imp6 := @_imp_gen6 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp7 := @_imp_gen7 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (LocallyContractibleSpace ((X))) →
          (TotallyPathDisconnectedSpace (X)) → (LocallyCountableSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.T339 _ _ h1 hn
            inferInstance) : LocallyCountableSpace (X))
      have _imp8 := @_imp_gen8 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (LocallyOrderableSpace (X)) →
          (LocallyPathConnectedSpace (X)) → (LocalHomotopy.LocalContractible ((X))) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.a5_1 _ _ inferInstance
            inferInstance hn) : LocalHomotopy.LocalContractible ((X)))
      have _imp9 := @_imp_gen9 (SuslinLine.Space h_ax0) inferInstance
      have _fact10 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      have _fact11 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact12 : ¬(TopologicalSpace.SeparableSpace (SuslinLine.Space h_ax0)) :=
          by exact SuslinLine.not_separableSpace h_ax0
      have _fact13 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact14 : TotallyPathDisconnectedSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · exact inferInstance
    · exact inferInstance
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5200` under `binary-souslin-tree`. -/
theorem tbe_op_5200 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.OtherPropertiesRowMUA4x065PerfectlyNormalAndConnectedAndNotSeparableAndWeH096B96
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PreconnectedSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (TopologicalSpace.SeparableSpace (x))) ∧
      (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    constructor
    · exact by exact SuslinLine.not_separableSpace h_ax0
    · exact inferInstance
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5226` under `binary-souslin-tree`. -/
theorem tbe_op_5226 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (LocallyConnectedSpace (x)) ∧ (PerfectlyNormalSpace (x)) ∧
      (¬ (SecondCountableTopology (x))) := by
    refine ⟨SuslinProductCone.Interval h_ax0, inferInstance, ?_⟩
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    constructor
    · exact inferInstance
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountableKNetwork (X)) →
          (CountableNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.network : CountableNetwork (X))
      have _imp0 := @_imp_gen0 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableNetwork (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableNetwork.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp2 := @_imp_gen2 (SuslinProductCone.Interval h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp3 := @_imp_gen3 (SuslinProductCone.Interval h_ax0) inferInstance
      have _fact4 : ¬(TopologicalSpace.SeparableSpace (SuslinProductCone.Interval h_ax0)) :=
          by exact SuslinProductCone.interval_not_separable h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5310` under `binary-souslin-tree`. -/
theorem tbe_op_5310 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyConnectedSpace (x)) ∧
      (¬ (TopologicalSpace.MetrizableSpace (x))) ∧ (PerfectlyNormalSpace (x)) ∧ (T0Space (x)) ∧
      (WeaklyLocallyCompactSpace (x)) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (PreconnectedSpace (X)) →
          (LocallyConnectedSpace (X)) := by
        intro X _ h1 h2
        let := h2
        exact (locallyConnectedSpace_of_exists_linearOrder h1 : LocallyConnectedSpace (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _fact1 : PreconnectedSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact2 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountableKNetwork (X)) →
          (CountableNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.network : CountableNetwork (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CountableNetwork (X)) →
          (HereditarilySeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountableNetwork.hereditarilySeparable : HereditarilySeparableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_separable :
            TopologicalSpace.SeparableSpace (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.MetrizableSpace (X)) → (SigmaLocallyFiniteBase (X)) := by
        intro X _ h1
        let := h1
        exact (sigmaLocallyFiniteBase_of_metrizableSpace : SigmaLocallyFiniteBase (X))
      have _imp4 := @_imp_gen4 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp5 := @_imp_gen5 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen6 : ∀ (X : Type _) [TopologicalSpace X], (SecondCountableTopology (X)) →
          (CountableKNetwork (X)) := by
        intro X _ h1
        let := h1
        exact (CountableKNetwork.of_secondCountable : CountableKNetwork (X))
      have _imp6 := @_imp_gen6 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen7 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp7 := @_imp_gen7 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen8 : ∀ (X : Type _) [TopologicalSpace X], (∀ S : Set (Set (X)), (∀ s ∈ S,
          IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
          (SigmaLocallyFiniteBase (X)) → (SecondCountableTopology (X)) := by
        intro X _ h1 h2
        let := h2
        exact (secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1 :
            SecondCountableTopology (X))
      have _imp8 := @_imp_gen8 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen9 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp9 := @_imp_gen9 (SuslinLine.Space h_ax0) inferInstance
      have _fact10 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact11 : ¬(TopologicalSpace.SeparableSpace (SuslinLine.Space h_ax0)) :=
          by exact SuslinLine.not_separableSpace h_ax0
      have _fact12 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · exact inferInstance
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (DSpace (X)) → (T0Space (X)) := by
        intro X _ h1
        let := h1
        exact (t0Space_of_dSpace : T0Space (X))
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∃ o : LinearOrder (X),
          @OrderTopology (X) _ o.toPreorder) → (LocallyOrderableSpace (X)) := by
        intro X _ h1
        exact (LocallyOrderableSpace.of_orderable h1 : LocallyOrderableSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LocallyHausdorffSpace (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyHausdorffSpace.t1 : T1Space (X))
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (LocallyOrderableSpace (X)) →
          (LocallyHausdorffSpace (X)) := by
        intro X _ h1
        let := h1
        exact (LocallyOrderableSpace.locally_hausdorff : LocallyHausdorffSpace (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (T1Space (X)) → (DSpace (X)) := by
        intro X _ h1
        let := h1
        exact (dSpace_of_t1Space : DSpace (X))
      have _imp4 := @_imp_gen4 (SuslinLine.Space h_ax0) inferInstance
      have _fact5 : ∃ o : LinearOrder (SuslinLine.Space h_ax0),
          @OrderTopology (SuslinLine.Space h_ax0) _ o.toPreorder :=
          by exact ⟨inferInstance, inferInstance⟩
      grind
    · exact inferInstance
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9045` under `binary-souslin-tree`. -/
theorem tbe_op_9045 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.Curated100Frontier9045 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (HereditarilySeparableSpace (x))) := by
    refine ⟨SuslinParovicenkoInterval.Space h_ax0, inferInstance, ?_⟩
    constructor
    · exact SuslinParovicenkoInterval.perfectlyNormalSpace
    constructor
    · exact SuslinParovicenkoInterval.separableSpace
    · exact SuslinParovicenkoInterval.not_hereditarilySeparableSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9905` under `binary-souslin-tree`. -/
theorem tbe_op_9905 (h_ax : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.Curated100Frontier9905 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧
      s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (∃ o : LinearOrder (x), @OrderTopology (x) _ o.toPreorder) ∧
      (¬ (HasCountableDispersionSet (x))) := by
    refine ⟨SuslinLine.Space h_ax0, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) := by
        intro X _ h1
        let := h1
        exact (countableChainCondition_of_hereditarilyLindelofSpace : ∀ S : Set (Set (X)),
            (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
      have _imp0 := @_imp_gen0 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (GDeltaSpace (X)) := by
        intro X _ h1
        let := h1
        exact (GDeltaSpace.of_perfectlyNormal : GDeltaSpace (X))
      have _imp1 := @_imp_gen1 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp2 := @_imp_gen2 (SuslinLine.Space h_ax0) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (GDeltaSpace (X)) →
          (LindelofSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (GDeltaSpace.hereditarilyLindelof : HereditarilyLindelofSpace (X))
      have _imp3 := @_imp_gen3 (SuslinLine.Space h_ax0) inferInstance
      have _fact4 : PerfectlyNormalSpace (SuslinLine.Space h_ax0) := inferInstance
      have _fact5 : SigmaCompactSpace (SuslinLine.Space h_ax0) := inferInstance
      grind
    constructor
    · exact by exact ⟨inferInstance, inferInstance⟩
    · exact Theorems.DispersionSetOnlyMainClosures.suslinLine_not_hasCountableDispersionSet
        h_ax0
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsSouslin
