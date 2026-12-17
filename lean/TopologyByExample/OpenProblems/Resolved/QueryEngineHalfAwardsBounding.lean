/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.Order
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.LeafBundle024
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.TriageBatch10Theorems

/-!
# Query-engine half-award batch (`QueryEngineHalfAwardsBounding`)

Certified one-sided consistency proofs (`H → P` or `H → ¬ P`) for 35 open
problems surfaced by the Topological Space Query Engine against verified spaces,
theorems, and forcing certificates in the library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsBounding
/-- Half-award (`consistent`) for `TBE-OP-0185` under `bounding-number-aleph-one`. -/
theorem tbe_op_0185 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    PearlTopologyProceedings1.PearlNewClassicNyikosSepUncountScatteredT5Zfc := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (T1Space (x)) ∧ (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (Countable (x))) ∧
      (ScatteredSpace (x)) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _fact1 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (IsGδ (Set.diagonal (X))) →
          (∀ x : (X), IsGδ ({x} : Set (X))) := by
        intro X _ h1
        exact (gdeltaPoints_of_gdeltaDiagonal h1 : ∀ x : (X), IsGδ ({x} : Set (X)))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (∀ x : (X), IsGδ ({x} : Set (X))) →
          (T1Space (X)) := by
        intro X _ h1
        exact (t1Space_of_gdeltaPoints h1 : T1Space (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SubmetrizableSpace (X)) →
          (IsGδ (Set.diagonal (X))) := by
        intro X _ h1
        let := h1
        exact (gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal (X)))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : SubmetrizableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.submetrizableSpace h_ax0
      grind
    constructor
    · exact TodorcevicStrongSSpace.separableSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.not_countable
    · exact TodorcevicStrongSSpace.scatteredSpace
  obtain ⟨X, tX, hCN, hT1, hSep, hUnc, hScat⟩ := hQ
  let := hCN
  let := hT1
  exact ⟨X, tX, {}, hSep, hUnc, hScat⟩

/-- Half-award (`consistent`) for `TBE-OP-0557` under `bounding-number-aleph-one`. -/
theorem tbe_op_0557 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    SetTheoreticFlagship.WatsonPerfectlyNormalLocallyCompactNonparacompact := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (T2Space (x)) ∧ (PerfectlyNormalSpace (x)) ∧
      (LocallyCompactSpace (x)) ∧ (¬ (ParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSSpace.t2Space h_ax0
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.locallyCompactSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ParacompactSpace (X)) →
          (MetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : MetacompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact4 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4634` under `bounding-number-aleph-one`. -/
theorem tbe_op_4634 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.PolytopeChStrictTightnessLtCharacterHereditarilySeparable := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ ((Cardinals.tightness (x)) ≤ (Cardinal.aleph0)) ∧
      ((Cardinal.aleph0) < (Cardinals.character (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.compactSpace
    constructor
    · exact TodorcevicStrongSCone.t2Space h_ax0
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.hereditarilySeparable_countablyTight : CountablyTightSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : HereditarilySeparableSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
      have _cb2 := Cardinals.tightness_eq_aleph0_iff (X := TodorcevicStrongSCone.Space)
      have _cb3 := Cardinals.aleph0_le_tightness (TodorcevicStrongSCone.Space)
      grind
    · classical
      by_contra h_neg
      have _fact0 : ¬(FirstCountableTopology (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_firstCountableTopology h_ax0
      have _cr1 := Cardinals.aleph0_le_character (TodorcevicStrongSCone.Space)
      have _cb2 := Cardinals.character_eq_aleph0_iff (X := TodorcevicStrongSCone.Space)
      have _cb3 := Cardinals.aleph0_le_character (TodorcevicStrongSCone.Space)
      have _cardbr4 : ¬(FirstCountableTopology (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_firstCountableTopology h_ax0
      grind
  obtain ⟨X, tX, hC, hT2, hHS, hTight, hChar⟩ := hQ
  refine ⟨X, tX, hC, hT2, hHS, ?_, ?_⟩
  · have hct : CountablyTightSpace X :=
      (Cardinals.tightness_eq_aleph0_iff (X := X)).mp
        (le_antisymm hTight (Cardinals.aleph0_le_tightness X))
    refine csInf_le' fun A x hx => ?_
    obtain ⟨B, hBA, hBcnt, hxB⟩ := hct.out A x hx
    exact ⟨B, hBA, Cardinal.le_aleph0_iff_set_countable.mpr hBcnt, hxB⟩
  · by_contra hle
    have hle' : topCharacter X ≤ ℵ₀ := not_lt.mp hle
    have hfc : FirstCountableTopology X := by
      classical
      refine ⟨fun x => ?_⟩
      have hxle : topCharacterAt X x ≤ ℵ₀ :=
        (le_ciSup Cardinal.bddAbove_of_small x).trans hle'
      have hne : {κ : Cardinal.{0} | ∃ ℬ : Set (Set X),
          (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
          (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}.Nonempty :=
        ⟨#{U : Set X | IsOpen U ∧ x ∈ U}, {U | IsOpen U ∧ x ∈ U},
          fun _ h => h, fun U hU hxU => ⟨U, ⟨hU, hxU⟩, Subset.rfl⟩, rfl⟩
      obtain ⟨ℬ, hℬo, hℬb, hℬcard⟩ := csInf_mem hne
      have hℬle : #ℬ ≤ ℵ₀ := hℬcard ▸ hxle
      have : Countable ℬ := (Cardinal.le_aleph0_iff_set_countable.mp hℬle).to_subtype
      have hhas : (𝓝 x).HasBasis (fun _ : ℬ => True) Subtype.val := by
        refine ⟨fun t => ⟨fun ht => ?_, fun ⟨U, _, hUt⟩ => ?_⟩⟩
        · obtain ⟨V, hVt, hVopen, hxV⟩ := mem_nhds_iff.mp ht
          obtain ⟨U, hUℬ, hUV⟩ := hℬb V hVopen hxV
          exact ⟨⟨U, hUℬ⟩, trivial, hUV.trans hVt⟩
        · exact mem_nhds_iff.mpr
            ⟨U.val, hUt, (hℬo U.val U.property).1, (hℬo U.val U.property).2⟩
      exact hhas.isCountablyGenerated
    have hcle : Cardinals.character X ≤ ℵ₀ :=
      ((Cardinals.character_eq_aleph0_iff (X := X)).mpr hfc).le
    exact hChar.not_ge hcle

/-- Half-award (`consistent`) for `TBE-OP-4825` under `bounding-number-aleph-one`. -/
theorem tbe_op_4825 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.OtherPropsFrontier06T6AndSeparableAndNotLindelof := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.separableSpace h_ax0
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4911` under `bounding-number-aleph-one`. -/
theorem tbe_op_4911 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.CompactHausdorffFrontierCccT5NotPerfectlyNormal := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (CompletelyNormalSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨OnePointTodorcevicStrongS, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X], ((CompactSpace (OnePoint X))) := by
        intro X _
        exact inferInstance
      have _tr0 := @_tr_gen0 (TodorcevicStrongSSpace) inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (R1Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : R1Space (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SoberSpace (X)) →
          (T0Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : T0Space (X))
      have _imp2 := @_imp_gen2 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (R1Space (X)) → (T0Space (X)) →
          (T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (t2_of_r1_t0 : T2Space (X))
      have _imp3 := @_imp_gen3 (OnePointTodorcevicStrongS) inferInstance
      have _tr_gen4 : ∀ (X : Type _) [TopologicalSpace X], ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) → (T2Space (X))) ∧ ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) →
          (WeaklyLocallyCompactSpace (X))) ∧ ((T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyRegularSpace (OnePoint X))) := by
        intro X _
        exact ⟨fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).1,
            fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).2,
            fun h₁ h₂ ↦ (@completelyRegularSpace_onePoint_iff X _ (@T2Space.t1Space X _ h₁)).2
            ⟨h₁, h₂⟩⟩
      have _tr4 := @_tr_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X], ((T2Space (X)) →
          (SoberSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (WellFilteredSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (CoherentSpace (OnePoint X))) ∧ ((T2Space (X)) → (FirstCountableTopology (X)) →
          (KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) →
          (LocallyCompactSpace (X))) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace (X))) := by
        intro X _
        exact ⟨fun h ↦ @OnePoint.soberSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.wellFilteredSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.coherentSpace_of_t2 X _ h,
            fun h₁ h₂ ↦ @OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂,
            fun h ↦ @OnePoint.locallyCompactSpace_of_onePoint X _ h,
            fun h ↦ @OnePoint.baireSpace_of_onePoint X _ h⟩
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact7 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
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
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen2 : ∀ (X : Type _) [TopologicalSpace X], (∀ S : Set (Set (OnePoint X)),
          (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) ↔ ((∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
          S.PairwiseDisjoint id → S.Countable)) := by
        intro X _
        exact ccc_onePoint_iff
      have _tr2 := @_tr_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : HereditarilySeparableSpace (TodorcevicStrongSSpace) :=
          todorcevicStrongS_hereditarilySeparable h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X], ((CompletelyNormalSpace (X)) →
          (T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyNormalSpace (OnePoint X))) := by
        intro X _
        exact fun _ _ _ ↦ completelyNormalSpace_onePoint
      have _tr1 := @_tr_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      have _fact3 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact4 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (SigmaCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SigmaCompactSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LindelofSpace (X)) →
          (PerfectlyNormalSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace :
            HereditarilyLindelofSpace (X))
      have _imp2 := @_imp_gen2 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen4 : ∀ (X : Type _) [TopologicalSpace X], ((CompactSpace (OnePoint X))) := by
        intro X _
        exact inferInstance
      have _tr4 := @_tr_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X],
          ((HereditarilyLindelofSpace (OnePoint X)) → (HereditarilyLindelofSpace (X))) := by
        intro X _
        exact onePoint_hereditarilyLindelofSpace_reflects
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4912` under `bounding-number-aleph-one`. -/
theorem tbe_op_4912 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.CompactHausdorffFrontierCccT5NotHereditarilyParacompact := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (CompletelyNormalSpace (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨OnePointTodorcevicStrongS, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X], ((CompactSpace (OnePoint X))) := by
        intro X _
        exact inferInstance
      have _tr0 := @_tr_gen0 (TodorcevicStrongSSpace) inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (R1Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : R1Space (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SoberSpace (X)) →
          (T0Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : T0Space (X))
      have _imp2 := @_imp_gen2 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (R1Space (X)) → (T0Space (X)) →
          (T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (t2_of_r1_t0 : T2Space (X))
      have _imp3 := @_imp_gen3 (OnePointTodorcevicStrongS) inferInstance
      have _tr_gen4 : ∀ (X : Type _) [TopologicalSpace X], ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) → (T2Space (X))) ∧ ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) →
          (WeaklyLocallyCompactSpace (X))) ∧ ((T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyRegularSpace (OnePoint X))) := by
        intro X _
        exact ⟨fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).1,
            fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).2,
            fun h₁ h₂ ↦ (@completelyRegularSpace_onePoint_iff X _ (@T2Space.t1Space X _ h₁)).2
            ⟨h₁, h₂⟩⟩
      have _tr4 := @_tr_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X], ((T2Space (X)) →
          (SoberSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (WellFilteredSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (CoherentSpace (OnePoint X))) ∧ ((T2Space (X)) → (FirstCountableTopology (X)) →
          (KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) →
          (LocallyCompactSpace (X))) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace (X))) := by
        intro X _
        exact ⟨fun h ↦ @OnePoint.soberSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.wellFilteredSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.coherentSpace_of_t2 X _ h,
            fun h₁ h₂ ↦ @OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂,
            fun h ↦ @OnePoint.locallyCompactSpace_of_onePoint X _ h,
            fun h ↦ @OnePoint.baireSpace_of_onePoint X _ h⟩
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact7 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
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
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen2 : ∀ (X : Type _) [TopologicalSpace X], (∀ S : Set (Set (OnePoint X)),
          (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
          S.Countable) ↔ ((∀ S : Set (Set (X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
          S.PairwiseDisjoint id → S.Countable)) := by
        intro X _
        exact ccc_onePoint_iff
      have _tr2 := @_tr_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : HereditarilySeparableSpace (TodorcevicStrongSSpace) :=
          todorcevicStrongS_hereditarilySeparable h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X], ((CompletelyNormalSpace (X)) →
          (T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyNormalSpace (OnePoint X))) := by
        intro X _
        exact fun _ _ _ ↦ completelyNormalSpace_onePoint
      have _tr1 := @_tr_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      have _fact3 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact4 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiWeight (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiWeight.separable : TopologicalSpace.SeparableSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X)) → (HereditarilyParacompactSpace (X)) →
          (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact :
            HereditarilyLindelofSpace (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (CountablePiCharacter (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiCharacter.of_first : CountablePiCharacter (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiCharacter (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (CountablePiWeight (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.c2_2 _ _ inferInstance
            inferInstance hn) : CountablePiWeight (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X], ((CountablePiWeight (X)) →
          (CountablePiWeight (OnePoint X))) := by
        intro X _
        exact CountablePiWeight.opc
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          ((HereditarilyLindelofSpace (OnePoint X)) → (HereditarilyLindelofSpace (X))) := by
        intro X _
        exact onePoint_hereditarilyLindelofSpace_reflects
      have _tr6 := @_tr_gen6 (TodorcevicStrongSSpace) inferInstance
      have _fact7 : FirstCountableTopology (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.firstCountableTopology
      have _fact8 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact9 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4913` under `bounding-number-aleph-one`. -/
theorem tbe_op_4913 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.CompactHausdorffFrontierCountablyTightT5NotHereditarilyParacompact := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧ (T2Space (x)) ∧
      (CountablyTightSpace (x)) ∧ (CompletelyNormalSpace (x)) ∧
      (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨OnePointTodorcevicStrongS, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _tr_gen0 : ∀ (X : Type _) [TopologicalSpace X], ((CompactSpace (OnePoint X))) := by
        intro X _
        exact inferInstance
      have _tr0 := @_tr_gen0 (TodorcevicStrongSSpace) inferInstance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RegularSpace (X)) →
          (R1Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : R1Space (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (SoberSpace (X)) →
          (T0Space (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : T0Space (X))
      have _imp2 := @_imp_gen2 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (R1Space (X)) → (T0Space (X)) →
          (T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (t2_of_r1_t0 : T2Space (X))
      have _imp3 := @_imp_gen3 (OnePointTodorcevicStrongS) inferInstance
      have _tr_gen4 : ∀ (X : Type _) [TopologicalSpace X], ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) → (T2Space (X))) ∧ ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) →
          (WeaklyLocallyCompactSpace (X))) ∧ ((T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyRegularSpace (OnePoint X))) := by
        intro X _
        exact ⟨fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).1,
            fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).2,
            fun h₁ h₂ ↦ (@completelyRegularSpace_onePoint_iff X _ (@T2Space.t1Space X _ h₁)).2
            ⟨h₁, h₂⟩⟩
      have _tr4 := @_tr_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X], ((T2Space (X)) →
          (SoberSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (WellFilteredSpace (OnePoint X))) ∧ ((T2Space (X)) →
          (CoherentSpace (OnePoint X))) ∧ ((T2Space (X)) → (FirstCountableTopology (X)) →
          (KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) →
          (LocallyCompactSpace (X))) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace (X))) := by
        intro X _
        exact ⟨fun h ↦ @OnePoint.soberSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.wellFilteredSpace_of_t2 X _ h,
            fun h ↦ @OnePoint.coherentSpace_of_t2 X _ h,
            fun h₁ h₂ ↦ @OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂,
            fun h ↦ @OnePoint.locallyCompactSpace_of_onePoint X _ h,
            fun h ↦ @OnePoint.baireSpace_of_onePoint X _ h⟩
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact7 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (FrechetUrysohnSpace (X)) →
          (SequentialSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SequentialSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SequentialSpace (X)) →
          (CountablyTightSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CompactHausdorff.sequential_countablyTight : CountablyTightSpace (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _fact2 : FrechetUrysohnSpace (OnePointTodorcevicStrongS) :=
          onePoint_todorcevicStrongS_frechetUrysohn h_ax0
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X], ((CompletelyNormalSpace (X)) →
          (T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyNormalSpace (OnePoint X))) := by
        intro X _
        exact fun _ _ _ ↦ completelyNormalSpace_onePoint
      have _tr1 := @_tr_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      have _fact3 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact4 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiWeight (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiWeight.separable : TopologicalSpace.SeparableSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
          (TopologicalSpace.SeparableSpace (X)) → (HereditarilyParacompactSpace (X)) →
          (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact :
            HereditarilyLindelofSpace (X))
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (CountablePiCharacter (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiCharacter.of_first : CountablePiCharacter (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiCharacter (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (CountablePiWeight (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.c2_2 _ _ inferInstance
            inferInstance hn) : CountablePiWeight (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X], ((CountablePiWeight (X)) →
          (CountablePiWeight (OnePoint X))) := by
        intro X _
        exact CountablePiWeight.opc
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen6 : ∀ (X : Type _) [TopologicalSpace X],
          ((HereditarilyLindelofSpace (OnePoint X)) → (HereditarilyLindelofSpace (X))) := by
        intro X _
        exact onePoint_hereditarilyLindelofSpace_reflects
      have _tr6 := @_tr_gen6 (TodorcevicStrongSSpace) inferInstance
      have _fact7 : FirstCountableTopology (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.firstCountableTopology
      have _fact8 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact9 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-4997` under `bounding-number-aleph-one`. -/
theorem tbe_op_4997 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompactSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) ∧ (T2Space (x)) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.compactSpace
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      grind
    · exact TodorcevicStrongSCone.t2Space h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-5151` under `bounding-number-aleph-one`. -/
theorem tbe_op_5151 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26
        := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyNormalSpace (x)) ∧
      (¬ (PerfectlyNormalSpace (x))) ∧ (RegularSpace (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) := by
    refine ⟨OnePointTodorcevicStrongS, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X], ((CompletelyNormalSpace (X)) →
          (T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyNormalSpace (OnePoint X))) := by
        intro X _
        exact fun _ _ _ ↦ completelyNormalSpace_onePoint
      have _tr1 := @_tr_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      have _fact3 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact4 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (SigmaCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : SigmaCompactSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp1 := @_imp_gen1 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (LindelofSpace (X)) →
          (PerfectlyNormalSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace :
            HereditarilyLindelofSpace (X))
      have _imp2 := @_imp_gen2 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen4 : ∀ (X : Type _) [TopologicalSpace X], ((CompactSpace (OnePoint X))) := by
        intro X _
        exact inferInstance
      have _tr4 := @_tr_gen4 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen5 : ∀ (X : Type _) [TopologicalSpace X],
          ((HereditarilyLindelofSpace (OnePoint X)) → (HereditarilyLindelofSpace (X))) := by
        intro X _
        exact onePoint_hereditarilyLindelofSpace_reflects
      have _tr5 := @_tr_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      grind
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _tr_gen1 : ∀ (X : Type _) [TopologicalSpace X], ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) → (T2Space (X))) ∧ ((T1Space (X)) →
          (CompletelyRegularSpace (OnePoint X)) →
          (WeaklyLocallyCompactSpace (X))) ∧ ((T2Space (X)) → (WeaklyLocallyCompactSpace (X)) →
          (CompletelyRegularSpace (OnePoint X))) := by
        intro X _
        exact ⟨fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).1,
            fun _ h ↦ (completelyRegularSpace_onePoint_iff.1 h).2,
            fun h₁ h₂ ↦ (@completelyRegularSpace_onePoint_iff X _ (@T2Space.t1Space X _ h₁)).2
            ⟨h₁, h₂⟩⟩
      have _tr1 := @_tr_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact3 : WeaklyLocallyCompactSpace (TodorcevicStrongSSpace) := by
        let := TodorcevicStrongSSpace.locallyCompactSpace h_ax0
        infer_instance
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiWeight (X)) →
          (TopologicalSpace.SeparableSpace (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiWeight.separable : TopologicalSpace.SeparableSpace (X))
      have _imp0 := @_imp_gen0 (OnePointTodorcevicStrongS) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (FirstCountableTopology (X)) →
          (CountablePiCharacter (X)) := by
        intro X _ h1
        let := h1
        exact (CountablePiCharacter.of_first : CountablePiCharacter (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CountablePiCharacter (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (CountablePiWeight (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Classical.byContradiction (fun hn ↦ @ForbiddenTriples.c2_2 _ _ inferInstance
            inferInstance hn) : CountablePiWeight (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _tr_gen3 : ∀ (X : Type _) [TopologicalSpace X], ((CountablePiWeight (X)) →
          (CountablePiWeight (OnePoint X))) := by
        intro X _
        exact CountablePiWeight.opc
      have _tr3 := @_tr_gen3 (TodorcevicStrongSSpace) inferInstance
      have _fact4 : FirstCountableTopology (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.firstCountableTopology
      have _fact5 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-6847` under `bounding-number-aleph-one`. -/
theorem tbe_op_6847 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier6847 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (PerfectlyNormalSpace (x)) ∧
      (TopologicalSpace.SeparableSpace (x)) ∧ (¬ (FullyT4Space (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.separableSpace h_ax0
    · exact TodorcevicStrongSSpace.not_fullyT4Space h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7003` under `bounding-number-aleph-one`. -/
theorem tbe_op_7003 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7003 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧
      s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (PerfectlyNormalSpace (x)) ∧ (¬ (FullyT4Space (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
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
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : HereditarilySeparableSpace (TodorcevicStrongSSpace) :=
          todorcevicStrongS_hereditarilySeparable h_ax0
      grind
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    · exact TodorcevicStrongSSpace.not_fullyT4Space h_ax0
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7006` under `bounding-number-aleph-one`. -/
theorem tbe_op_7006 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7006 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyCompactSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (ParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSSpace.locallyCompactSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ParacompactSpace (X)) →
          (MetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : MetacompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact4 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7079` under `bounding-number-aleph-one`. -/
theorem tbe_op_7079 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7079 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7086` under `bounding-number-aleph-one`. -/
theorem tbe_op_7086 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7086 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RealcompactSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ 2 ^ Cardinal.continuum) → (BelowMeasurable (X)) := by
        intro X _ h1
        exact (BelowMeasurable.two_continuum h1 : BelowMeasurable (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X],
          (Cardinal.mk (X) ≤ Cardinal.continuum) →
          (Cardinal.mk (X) ≤ 2 ^ Cardinal.continuum) := by
        intro X _ h1
        exact (CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1 : Cardinal.mk (X) ≤ 2
            ^ Cardinal.continuum)
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyRealcompactSpace (X)) → (RealcompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (realcompact_of_hereditary : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp3 := @_imp_gen3 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (T2Space (X)) → (CompletelyRegularSpace (X) ∧ T2Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace (X) ∧ T2Space (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (SubmetrizableSpace (X)) →
          (BelowMeasurable (X)) → (CompletelyRegularSpace (X) ∧ T2Space (X)) →
          (HereditarilyRealcompactSpace (X)) := by
        intro X _ h1 h2 h3
        let := h1
        let := h2
        exact (PiReal4.submetric_real h3 : HereditarilyRealcompactSpace (X))
      have _imp5 := @_imp_gen5 (TodorcevicStrongSSpace) inferInstance
      have _fact6 : Cardinal.mk (TodorcevicStrongSSpace) ≤ Cardinal.continuum :=
          todorcevicStrongS_cardinalityAtMostContinuum
      have _fact7 : SubmetrizableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.submetrizableSpace h_ax0
      have _fact8 : T2Space (TodorcevicStrongSSpace) := TodorcevicStrongSSpace.t2Space h_ax0
      have _fact9 : ZeroDimensionalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
      grind
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7156` under `bounding-number-aleph-one`. -/
theorem tbe_op_7156 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7156 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : ZeroDimensionalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
      grind
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7184` under `bounding-number-aleph-one`. -/
theorem tbe_op_7184 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7184 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ZeroDimensionalSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        exact @instCompletelyRegularSpaceOfZeroDimensionalSpace X _ h1
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _fact1 : ZeroDimensionalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
      grind
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7331` under `bounding-number-aleph-one`. -/
theorem tbe_op_7331 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7331 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (HereditarilyLindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _fact3 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact4 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (RegularSpace (X)) → (HereditarilyParacompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact :
            HereditarilyParacompactSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSCone.Space) inferInstance
      have _fact5 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact6 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact7 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7352` under `bounding-number-aleph-one`. -/
theorem tbe_op_7352 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7352 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (HereditarilyLindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _fact2 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact3 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (RegularSpace (X)) → (HereditarilyParacompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact :
            HereditarilyParacompactSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSCone.Space) inferInstance
      have _fact5 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact6 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact7 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7354` under `bounding-number-aleph-one`. -/
theorem tbe_op_7354 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7354 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _fact3 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact4 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7365` under `bounding-number-aleph-one`. -/
theorem tbe_op_7365 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7365 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _fact2 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact3 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7441` under `bounding-number-aleph-one`. -/
theorem tbe_op_7441 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7441 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (∀ S : Set (Set (x)), (∀ s ∈ S, IsOpen s ∧
      s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ∧ (PerfectlyNormalSpace (x)) ∧ (¬ (MetacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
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
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (CountableSpread (X)) := by
        intro X _ h1
        let := h1
        exact (countableSpread_of_hereditarilySeparable : CountableSpread (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : HereditarilySeparableSpace (TodorcevicStrongSSpace) :=
          todorcevicStrongS_hereditarilySeparable h_ax0
      grind
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact3 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7587` under `bounding-number-aleph-one`. -/
theorem tbe_op_7587 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7587 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (LocallyCompactSpace (x)) ∧
      (PerfectlyNormalSpace (x)) ∧ (¬ (MetacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSSpace.locallyCompactSpace h_ax0
    constructor
    · exact TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact3 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7657` under `bounding-number-aleph-one`. -/
theorem tbe_op_7657 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7657 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RegularSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _fact3 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact4 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7690` under `bounding-number-aleph-one`. -/
theorem tbe_op_7690 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7690 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (CompletelyRegularSpace (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _fact2 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact3 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7717` under `bounding-number-aleph-one`. -/
theorem tbe_op_7717 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7717 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RealcompactSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7835` under `bounding-number-aleph-one`. -/
theorem tbe_op_7835 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7835 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (FullyT4Space (x) ∧ T1Space (x)) ∧
      (HereditarilySeparableSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (ClosedRetracts (X)) →
          (T1Space (X)) := by
        intro X _ h1
        let := h1
        exact (t1_of_closedRetracts : T1Space (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (ParacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (paracompactSpace_of_compactSpace : ParacompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (T2Space (X)) →
          (ClosedRetracts (X)) := by
        intro X _ h1
        let := h1
        exact (closedRetracts_of_t2 : ClosedRetracts (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (NormalSpace (X)) := by
        intro X _ h1 h2
        exact @NormalSpace.of_compactSpace_r1Space X _ h1 (@T2Space.r1Space X _ h2)
      have _imp3 := @_imp_gen3 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X], (FullyT4Space (X)) →
          (T1Space (X)) → (FullyT4Space (X) ∧ T1Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (fullyNormalSpace_of_fullyT4Space_of_t1Space : FullyT4Space (X) ∧ T1Space (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen5 : ∀ (X : Type _) [TopologicalSpace X], (NormalSpace (X)) →
          (ParacompactSpace (X)) → (FullyT4Space (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (fullyT4Space_of_normalSpace_of_paracompactSpace : FullyT4Space (X))
      have _imp5 := @_imp_gen5 (TodorcevicStrongSCone.Space) inferInstance
      have _fact6 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact7 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7847` under `bounding-number-aleph-one`. -/
theorem tbe_op_7847 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7847 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (LindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · exact TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
    · exact TodorcevicStrongSSpace.not_lindelofSpace
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7877` under `bounding-number-aleph-one`. -/
theorem tbe_op_7877 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7877 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RealcompactSpace (x)) ∧ (¬ (HereditarilyLindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompletelyRegularSpace (X)) →
          (RegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : RegularSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (RealcompactSpace (X)) →
          (CompletelyRegularSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyRegularSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen3 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (RegularSpace (X)) → (HereditarilyParacompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact :
            HereditarilyParacompactSpace (X))
      have _imp3 := @_imp_gen3 (TodorcevicStrongSCone.Space) inferInstance
      have _imp_gen4 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp4 := @_imp_gen4 (TodorcevicStrongSCone.Space) inferInstance
      have _fact5 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact6 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact7 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-7885` under `bounding-number-aleph-one`. -/
theorem tbe_op_7885 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7885 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (RealcompactSpace (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSCone.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSCone.hereditarilySeparableSpace h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (CompactSpace (X)) →
          (T2Space (X)) → (RealcompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (RealcompactSpace.of_compactSpace : RealcompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : CompactSpace (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.compactSpace
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X],
          (HereditarilyParacompactSpace (X)) → (T2Space (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (CompactHausdorff.hereditarilyParacompact_t2_completelyNormal :
            CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSCone.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSCone.Space)) :=
          TodorcevicStrongSCone.not_completelyNormalSpace h_ax0
      have _fact2 : T2Space (TodorcevicStrongSCone.Space) :=
          TodorcevicStrongSCone.t2Space h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8612` under `bounding-number-aleph-one`. -/
theorem tbe_op_8612 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier8612 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (HereditarilyLindelofSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · exact TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _fact1 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8626` under `bounding-number-aleph-one`. -/
theorem tbe_op_8626 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier8626 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (PerfectlyNormalSpace (x))) := by
    refine ⟨TodorcevicStrongSProdSeq.Space, inferInstance, ?_⟩
    constructor
    · exact TodorcevicStrongSProdSeq.hereditarilySeparableSpace h_ax0
    constructor
    · exact TodorcevicStrongSProdSeq.zeroDimensionalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (CompletelyNormalSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : CompletelyNormalSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSProdSeq.Space) inferInstance
      have _fact1 : ¬(CompletelyNormalSpace (TodorcevicStrongSProdSeq.Space)) :=
          TodorcevicStrongSProdSeq.not_completelyNormalSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-8937` under `bounding-number-aleph-one`. -/
theorem tbe_op_8937 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier8937 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (ZeroDimensionalSpace (x)) ∧ (¬ (HereditarilyParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · exact TodorcevicStrongSSpace.zeroDimensionalSpace h_ax0
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilyLindelofSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : LindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (HereditarilySeparableSpace (X)) →
          (HereditarilyParacompactSpace (X)) → (HereditarilyLindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact
            (hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace
            : HereditarilyLindelofSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : HereditarilySeparableSpace (TodorcevicStrongSSpace) :=
          todorcevicStrongS_hereditarilySeparable h_ax0
      have _fact3 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9244` under `bounding-number-aleph-one`. -/
theorem tbe_op_9244 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier9244 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (ParacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (CoreCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coreCompactSpace_of_locallyCompactSpace : CoreCompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (ShrinkingSpace (X)) := by
        intro X _ h1
        let := h1
        exact (shrinking_of_perfectlyNormal : ShrinkingSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CoreCompactSpace (X)) →
          (ShrinkingSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatQ.locallyRelativelyCompact_of_shrinking : LocallyRelativelyCompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : LocallyCompactSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.locallyCompactSpace h_ax0
      have _fact4 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (ParacompactSpace (X)) →
          (MetacompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (inferInstance : MetacompactSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact4 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9864` under `bounding-number-aleph-one`. -/
theorem tbe_op_9864 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier9864 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (MetacompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (CoreCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coreCompactSpace_of_locallyCompactSpace : CoreCompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (ShrinkingSpace (X)) := by
        intro X _ h1
        let := h1
        exact (shrinking_of_perfectlyNormal : ShrinkingSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CoreCompactSpace (X)) →
          (ShrinkingSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatQ.locallyRelativelyCompact_of_shrinking : LocallyRelativelyCompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : LocallyCompactSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.locallyCompactSpace h_ax0
      have _fact4 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (MetacompactSpace (X)) →
          (MetaLindelofSpace (X)) := by
        intro X _ h1
        let := h1
        exact (meta_of_metacompact : MetaLindelofSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (MetaLindelofSpace (X)) →
          (TopologicalSpace.SeparableSpace (X)) → (LindelofSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (Refinements.lindelof_of_meta_separable : LindelofSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _fact2 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      have _fact3 : TopologicalSpace.SeparableSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.separableSpace h_ax0
      grind
  exact hQ

/-- Half-award (`consistent`) for `TBE-OP-9907` under `bounding-number-aleph-one`. -/
theorem tbe_op_9907 (h_ax : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier9907 := by
  let h_ax0 := h_ax
  have hQ : ∃ (x : Type) (_ : TopologicalSpace x), (HereditarilySeparableSpace (x)) ∧
      (LocallyRelativelyCompactSpace (x)) ∧ (¬ (SigmaCompactSpace (x))) := by
    refine ⟨TodorcevicStrongSSpace, inferInstance, ?_⟩
    constructor
    · exact todorcevicStrongS_hereditarilySeparable h_ax0
    constructor
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (LocallyCompactSpace (X)) →
          (CoreCompactSpace (X)) := by
        intro X _ h1
        let := h1
        exact (coreCompactSpace_of_locallyCompactSpace : CoreCompactSpace (X))
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen1 : ∀ (X : Type _) [TopologicalSpace X], (PerfectlyNormalSpace (X)) →
          (ShrinkingSpace (X)) := by
        intro X _ h1
        let := h1
        exact (shrinking_of_perfectlyNormal : ShrinkingSpace (X))
      have _imp1 := @_imp_gen1 (TodorcevicStrongSSpace) inferInstance
      have _imp_gen2 : ∀ (X : Type _) [TopologicalSpace X], (CoreCompactSpace (X)) →
          (ShrinkingSpace (X)) → (LocallyRelativelyCompactSpace (X)) := by
        intro X _ h1 h2
        let := h1
        let := h2
        exact (SatQ.locallyRelativelyCompact_of_shrinking : LocallyRelativelyCompactSpace (X))
      have _imp2 := @_imp_gen2 (TodorcevicStrongSSpace) inferInstance
      have _fact3 : LocallyCompactSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.locallyCompactSpace h_ax0
      have _fact4 : PerfectlyNormalSpace (TodorcevicStrongSSpace) :=
          TodorcevicStrongSSpace.perfectlyNormalSpace h_ax0
      grind
    · classical
      by_contra h_neg
      have _imp_gen0 : ∀ (X : Type _) [TopologicalSpace X], (SigmaCompactSpace (X)) →
          (LindelofSpace (X)) := by
        intro X _ h1
        exact @instLindelofSpaceOfSigmaCompactSpace X _ h1
      have _imp0 := @_imp_gen0 (TodorcevicStrongSSpace) inferInstance
      have _fact1 : ¬(LindelofSpace (TodorcevicStrongSSpace)) :=
          TodorcevicStrongSSpace.not_lindelofSpace
      grind
  exact hQ
end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsBounding
