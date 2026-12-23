/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortBouquetTransfers
public import TopologyByExample.Spaces.AmalgamBouquetValues
public import TopologyByExample.Spaces.SharpBouquetModels
public import TopologyByExample.Spaces.LiphamSharpSymmetry

/-!
# Transfer theorems for the bouquets of three metrizable models

The bouquets of copies of the countable and the uniform metric bridge tree, and of the complete
metric amalgam, are formed with product collars, with stars at one shared port, or with the final
topology. We state which properties of the base they have, as consequences of the general theorems
on bouquets along ports.

## Main results

* `TopologyByExample.MetricBridge.plain_separation_transfers`, `plain_convergence_transfers`,
  `loosePlain_transfers`: the sharp and loose metric bridge bouquets.
* `TopologyByExample.MetricBridge.final_separation_transfers`, `final_convergence_transfers`,
  `final_covering_transfers`, `final_chains`: the metric bridge bouquets with the final topology.
* `TopologyByExample.LiphamAmalgam.Over`, `LooseOver` and `FinalOver`: the same for
  the three bouquets of copies of the amalgam.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

namespace MetricBridge

open FanBridgeTree BiconnectedBridge FanTests PrunedFan LiphamBouquet

variable {A : Type} [FanTests.System A] [Infinite A]

private theorem nontrivial_model' : Nontrivial (MetricBridge.Space A) :=
  ⟨⟨_, _, fun h ↦ (SharpBouquet.secondPort (ports (A := A))).ne (Subtype.ext h)⟩⟩

private theorem not_ccc_model' : ¬∀ S : Set (Set (MetricBridge.Space A)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ notLindelof (A := A) (lindelofSpace_of_paracompactSpace_of_ccc h)

variable (B : Type*) [TopologicalSpace B]

section Collars

variable (loose : Bool)

/-- Separation axioms of the sharp and the loose metric bridge bouquets. -/
theorem plain_separation_transfers :
    (T25Space B → T25Space (PlainOver (A := A) loose B)) ∧
    (T25Space (PlainOver (A := A) loose B) → T25Space B) ∧
    (RegularSpace B → RegularSpace (PlainOver (A := A) loose B)) ∧
    (RegularSpace (PlainOver (A := A) loose B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (PlainOver (A := A) loose B)) ∧
    (CompletelyRegularSpace (PlainOver (A := A) loose B) → CompletelyRegularSpace B) :=
  SharpBouquet.separation_transfers B _ _ (ports (A := A)).closed loose

/-- Convergence in the sharp and the loose metric bridge bouquets. -/
theorem plain_convergence_transfers :
    (CountablyTightSpace B → CountablyTightSpace (PlainOver (A := A) loose B)) ∧
    (CountablyTightSpace (PlainOver (A := A) loose B) → CountablyTightSpace B) ∧
    (FrechetUrysohnSpace (PlainOver (A := A) loose B) → FrechetUrysohnSpace B) ∧
    (SequentialSpace (PlainOver (A := A) loose B) → SequentialSpace B) :=
  SharpBouquet.convergence_transfers B _ _ (ports (A := A)).closed loose

/-- Further separation properties of the loose metric bridge bouquets. -/
theorem loosePlain_transfers [Scale A] :
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (PlainOver (A := A) true B)) ∧
    (FunctionallyHausdorffSpace (PlainOver (A := A) true B) → FunctionallyHausdorffSpace B) ∧
    (NormalSpace (PlainOver (A := A) true B) → NormalSpace B) ∧
    (ParacompactSpace (PlainOver (A := A) true B) → ParacompactSpace B) ∧
    SemiregularSpace (PlainOver (A := A) true B) :=
  have := nontrivial_model' (A := A)
  SharpBouquet.loose_transfers B _ _ (ports (A := A)).closed (neBot_of_preconnected _)

end Collars

section Final

variable [Nonempty B]

/-- Separation axioms of the metric bridge bouquets with the final topology. -/
theorem final_separation_transfers [Scale A] :
    (T2Space B → T2Space (Over (ports (A := A)) B)) ∧
    (T25Space B → T25Space (Over (ports (A := A)) B)) ∧
    (T25Space (Over (ports (A := A)) B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Over (ports (A := A)) B)) ∧
    (FunctionallyHausdorffSpace (Over (ports (A := A)) B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Over (ports (A := A)) B)) ∧
    (RegularSpace (Over (ports (A := A)) B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Over (ports (A := A)) B)) ∧
    (CompletelyRegularSpace (Over (ports (A := A)) B) → CompletelyRegularSpace B) ∧
    (NormalSpace (Over (ports (A := A)) B) → NormalSpace B) ∧
    (ParacompactSpace (Over (ports (A := A)) B) → ParacompactSpace B) ∧
    SemiregularSpace (Over (ports (A := A)) B) :=
  have := nontrivial_model' (A := A)
  PortBouquet.separation_transfers B _ (ports (A := A)).closed
    (SharpBouquet.secondPort (ports (A := A))) fun _ ↦ neBot_of_preconnected _

/-- Convergence in the metric bridge bouquets with the final topology. -/
theorem final_convergence_transfers [Scale A] :
    (CountablyTightSpace B → CountablyTightSpace (Over (ports (A := A)) B)) ∧
    (CountablyTightSpace (Over (ports (A := A)) B) → CountablyTightSpace B) ∧
    (SequentialSpace B → SequentialSpace (Over (ports (A := A)) B)) ∧
    (SequentialSpace (Over (ports (A := A)) B) → SequentialSpace B) ∧
    (T1Space B → FrechetUrysohnSpace (Over (ports (A := A)) B) → DiscreteTopology B) :=
  have := nontrivial_model' (A := A)
  PortBouquet.convergence_transfers B _ (ports (A := A)).closed (neBot_of_preconnected _)

/-- Covering properties of the metric bridge bouquets with the final topology. -/
theorem final_covering_transfers :
    (MetacompactSpace B → MetacompactSpace (Over (ports (A := A)) B)) ∧
    (MetacompactSpace (Over (ports (A := A)) B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Over (ports (A := A)) B)) ∧
    (CountablyMetacompactSpace (Over (ports (A := A)) B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (Over (ports (A := A)) B)) ∧
    (CountablyParacompactSpace (Over (ports (A := A)) B) → CountablyParacompactSpace B) :=
  PortBouquet.covering_transfers B _ (ports (A := A)).closed

/-- The metric bridge bouquets with the final topology are not separable, do not satisfy the
countable chain condition, and are neither pseudocompact nor strongly connected. -/
theorem final_chains :
    ¬SeparableSpace (Over (ports (A := A)) B) ∧
    (¬∀ S : Set (Set (Over (ports (A := A)) B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧
    ¬PseudocompactSpace (Over (ports (A := A)) B) ∧
    ¬StronglyConnectedSpace (Over (ports (A := A)) B) := by
  have := nontrivial_model' (A := A)
  refine ⟨fun _ ↦ ?_, PortBouquet.not_countableChainCondition B _ not_ccc_model',
    PortBouquet.not_pseudocompactSpace B _ fun _ ↦ ?_, PortBouquet.not_stronglyConnectedSpace B _
      not_stronglyConnectedSpace_of_functionallyHausdorffSpace⟩
  · have : SeparableSpace (MetricBridge.Space A) :=
      (PortBouquet.surjective_project B (port (ports (A := A)))).denseRange.separableSpace
        (PortBouquet.continuous_project B _)
    let := metrizableSpaceMetric (MetricBridge.Space A)
    have := UniformSpace.secondCountable_of_separable (MetricBridge.Space A)
    exact notLindelof (A := A) inferInstance
  · let := compactSpace_of_pseudocompact_metacompact (X := MetricBridge.Space A)
    exact notLindelof (A := A) inferInstance

end Final

end MetricBridge

namespace LiphamAmalgam

open LiphamSharp LiphamDoubled MetricZFC

/-- The loose bouquet of copies of the amalgam over `B`: product collars at the base, uniform
tubes at the shared ports other than `secondPort`, and stars at `secondPort`. -/
abbrev LooseOver (B : Type*) := SharpBouquet.Space B port secondPort true

variable (B : Type*) [TopologicalSpace B]

/-- The amalgam is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace_model : ¬SequentiallyDiscreteSpace Model :=
  have : (𝓝[≠] port.val).NeBot := neBot_of_preconnected _
  not_sequentiallyDiscreteSpace_of_neBot port.val

section Both

variable (loose : Bool)

/-- Separation axioms of the sharp and the loose amalgam bouquet. -/
theorem both_separation_transfers :
    (T25Space B → T25Space (SharpBouquet.Space B port secondPort loose)) ∧
    (T25Space (SharpBouquet.Space B port secondPort loose) → T25Space B) ∧
    (RegularSpace B → RegularSpace (SharpBouquet.Space B port secondPort loose)) ∧
    (RegularSpace (SharpBouquet.Space B port secondPort loose) → RegularSpace B) ∧
    (CompletelyRegularSpace B →
      CompletelyRegularSpace (SharpBouquet.Space B port secondPort loose)) ∧
    (CompletelyRegularSpace (SharpBouquet.Space B port secondPort loose) →
      CompletelyRegularSpace B) :=
  SharpBouquet.separation_transfers B _ _ ports_closed loose

/-- Convergence in the sharp and the loose amalgam bouquet. -/
theorem both_convergence_transfers :
    (CountablyTightSpace B →
      CountablyTightSpace (SharpBouquet.Space B port secondPort loose)) ∧
    (CountablyTightSpace (SharpBouquet.Space B port secondPort loose) →
      CountablyTightSpace B) ∧
    (FrechetUrysohnSpace (SharpBouquet.Space B port secondPort loose) →
      FrechetUrysohnSpace B) ∧
    (SequentialSpace (SharpBouquet.Space B port secondPort loose) → SequentialSpace B) :=
  SharpBouquet.convergence_transfers B _ _ ports_closed loose

/-- Neither amalgam bouquet over a nonempty base is sequentially discrete. -/
theorem both_not_sequentiallyDiscreteSpace [Nonempty B] :
    ¬SequentiallyDiscreteSpace (SharpBouquet.Space B port secondPort loose) :=
  SharpBouquet.notSD B _ _ loose not_sequentiallyDiscreteSpace_model

end Both

/-- Paracompactness and normality of the sharp amalgam bouquet over a Hausdorff base. -/
theorem sharp_paracompact_transfers :
    (T2Space B → ParacompactSpace B → NormalSpace (Over B)) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Over B)) :=
  ⟨fun _ _ ↦ normalSpace B, fun _ _ ↦ paracompactSpace B⟩

/-! ### The loose amalgam bouquet -/

/-- Separation axioms of the loose amalgam bouquet. -/
theorem loose_separation :
    (T1Space B → T1Space (LooseOver B)) ∧ (T2Space B → T2Space (LooseOver B)) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (LooseOver B)) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (LooseOver B)) ∧
    (CompletelyNormalSpace B → CompletelyNormalSpace (LooseOver B)) ∧
    (CompletelyNormalSpace (LooseOver B) → CompletelyNormalSpace B) ∧
    (PerfectlyNormalSpace B → PerfectlyNormalSpace (LooseOver B)) ∧
    (PerfectlyNormalSpace (LooseOver B) → PerfectlyNormalSpace B) :=
  ⟨fun _ ↦ SharpBouquet.t1Space B _ _ true ports_closed,
    fun _ ↦ SharpBouquet.t2Space B _ _ true ports_closed,
    fun _ _ ↦ SharpBouquet.normalSpace B _ _ true ports_closed,
    fun _ _ ↦ SharpBouquet.paracompactSpace B _ _ true ports_closed,
    (SharpBouquet.completelyNormal_iff B _ _ true ports_closed).mp,
    (SharpBouquet.completelyNormal_iff B _ _ true ports_closed).mpr,
    (SharpBouquet.perfectlyNormal_iff B _ _ true ports_closed).mp,
    (SharpBouquet.perfectlyNormal_iff B _ _ true ports_closed).mpr⟩

/-- Further separation properties of the loose amalgam bouquet. -/
theorem loose_transfers :
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (LooseOver B)) ∧
    (FunctionallyHausdorffSpace (LooseOver B) → FunctionallyHausdorffSpace B) ∧
    (NormalSpace (LooseOver B) → NormalSpace B) ∧
    (ParacompactSpace (LooseOver B) → ParacompactSpace B) ∧ SemiregularSpace (LooseOver B) :=
  SharpBouquet.loose_transfers B _ _ ports_closed (neBot_of_preconnected _)

/-- Covering properties of the loose amalgam bouquet. -/
theorem loose_covering :
    (MetacompactSpace B → MetacompactSpace (LooseOver B)) ∧
    (MetacompactSpace (LooseOver B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (LooseOver B)) ∧
    (CountablyMetacompactSpace (LooseOver B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (LooseOver B)) ∧
    (CountablyParacompactSpace (LooseOver B) → CountablyParacompactSpace B) :=
  ⟨(SharpBouquet.metacompactSpace_iff B _ _ true ports_closed).mpr,
    (SharpBouquet.metacompactSpace_iff B _ _ true ports_closed).mp,
    (SharpBouquet.countablyMetacompactSpace_iff B _ _ true ports_closed).mpr,
    (SharpBouquet.countablyMetacompactSpace_iff B _ _ true ports_closed).mp,
    (SharpBouquet.countablyParacompactSpace_iff B _ _ true ports_closed).mpr,
    (SharpBouquet.countablyParacompactSpace_iff B _ _ true ports_closed).mp⟩

section Nonempty

variable [Nonempty B]

/-- Convergence in the loose amalgam bouquet over a first countable or infinite base. -/
theorem loose_convergence :
    (FirstCountableTopology B → FrechetUrysohnSpace (LooseOver B)) ∧
    (FirstCountableTopology (LooseOver B) → Finite B) := by
  refine ⟨fun _ ↦ SharpBouquet.frechet_loose B _ _ ports_closed, fun h ↦ ?_⟩
  by_contra hn
  have : Infinite B := not_finite_iff_infinite.mp hn
  refine SharpBouquet.notFirst_loose B port secondPort ports_closed (fun V hV hq ↦ ?_) h
  exact exists_notMem_of_isOpen ports_closed not_isOpen_singleton hV hq

/-- The loose amalgam bouquet is a Baire space. -/
theorem loose_baireSpace : BaireSpace (LooseOver B) := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  have : BaireSpace (portsᶜ : Set Model) := hPo.baireSpace
  let e : B → (portsᶜ : Set Model) → LooseOver B := fun b y ↦
    SharpBouquet.copy B port secondPort true b y.val
  refine baireSpace_of_dense_iUnion_range e
    (fun b ↦ (SharpBouquet.continuous_copy B _ _ true b).comp continuous_subtypeVal)
    (fun b t ht ↦ ?_) ?_
  · rw [show e b '' t = SharpBouquet.copy B port secondPort true b '' (Subtype.val '' t) by
      rw [← image_comp]
      rfl]
    exact SharpBouquet.open_copy B _ _ true b (hPo.isOpenMap_subtypeVal t ht) (by
      rintro _ ⟨z, -, rfl⟩
      exact z.property)
  · refine dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_
    obtain ⟨b, y, rfl⟩ := SharpBouquet.exists_copy B port secondPort true x
    obtain ⟨z, hzO, hzP⟩ := exists_notMem_of_isOpen ports_closed not_isOpen_singleton
      (hO.preimage (SharpBouquet.continuous_copy B _ _ true b)) (show y ∈ _ from hx)
    exact ⟨_, hzO, mem_iUnion.mpr ⟨b, ⟨z, hzP⟩, rfl⟩⟩

omit [Nonempty B] in
/-- Over a totally disconnected base the shared ports form a countable dispersion set. -/
theorem loose_hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (LooseOver B) := by
  have hD : ∀ k ∈ amalgamCore,
      (SharpBouquet.project B port secondPort true ⁻¹' {k}).Subsingleton := by
    intro k hk x hx y hy
    have hkP : k ∈ ports := mem_insert_of_mem _ hk
    have hne : (⟨k, hkP⟩ : ports) ≠ port := fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rwa [← this])
    let q : PortBouquet.Other port := ⟨⟨k, hkP⟩, hne⟩
    exact (SharpBouquet.eq_shared_of_project_eq B port secondPort true q hx).trans
      (SharpBouquet.eq_shared_of_project_eq B port secondPort true q hy).symm
  refine hasCountableDispersionSet_of_coreIntersection ?_
    (coreIntersection_of_light (SharpBouquet.continuous_project B _ _ true)
      (SharpBouquet.isTotallyDisconnected_fiber B _ _ true ports_closed) hD
      amalgam_coreIntersection)
  exact Set.Countable.mono
    (s₂ := ⋃ k ∈ amalgamCore, SharpBouquet.project B port secondPort true ⁻¹' {k})
    (fun x hx ↦ mem_biUnion (x := SharpBouquet.project B port secondPort true x) hx rfl)
    (amalgamCore_countable.biUnion fun k hk ↦ (hD k hk).countable)

/-- A point removed from one copy of the amalgam leaves a connected set, so the loose bouquet has
no dispersion point. -/
theorem loose_not_hasDispersionPoint : ¬HasDispersionPoint (LooseOver B) := by
  intro h
  obtain ⟨w, hw⟩ := h.exists_point
  let c := SharpBouquet.copy B port secondPort true (Classical.arbitrary B)
  have hc := SharpBouquet.injective_copy B port secondPort true (Classical.arbitrary B)
  have hF : (c ⁻¹' {w}).Finite := (subsingleton_singleton.preimage hc).finite
  have hC := MetricZFC.Complete.isConnected_compl_finite MetricZFC.plan _ hF
  have hs := hw (c '' (c ⁻¹' {w})ᶜ) (by rintro _ ⟨y, hy, rfl⟩ h; exact hy h)
    (hC.isPreconnected.image c (SharpBouquet.continuous_copy B _ _ true _).continuousOn)
  exact hF.infinite_compl.nontrivial.not_subsingleton (hc.subsingleton_image_iff.mp hs)

/-- Dispersion, category and size of the loose amalgam bouquet. -/
theorem loose_dispersion :
    (TotallyDisconnectedSpace B → BiconnectedSpace (LooseOver B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (LooseOver B)) ∧
    ¬HasDispersionPoint (LooseOver B) ∧ BaireSpace (LooseOver B) ∧
    ¬LindelofSpace (LooseOver B) ∧ ¬SeparableSpace (LooseOver B) ∧
    (¬∀ S : Set (Set (LooseOver B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧
    ¬PseudocompactSpace (LooseOver B) ∧ ¬StronglyConnectedSpace (LooseOver B) := by
  have hs := (SharpBouquet.surjective_project B port secondPort true)
  have hc := SharpBouquet.continuous_project B port secondPort true
  have hl : ¬LindelofSpace (LooseOver B) := fun _ ↦
    LiphamDoubled.amalgam_not_lindelofSpace (.of_continuous_surjective hc hs)
  refine ⟨fun _ ↦ SharpBouquet.biconnected B _ _ true ports_closed ports_intersection,
    fun _ ↦ loose_hasCountableDispersionSet B, loose_not_hasDispersionPoint B,
    loose_baireSpace B, hl, fun _ ↦ MetricZFC.amalgam_not_separable
      (hs.denseRange.separableSpace hc), SharpBouquet.not_countableChainCondition B _ _ true
      fun h ↦ LiphamDoubled.amalgam_not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h),
    fun _ ↦ ?_, SharpBouquet.not_stronglyConnectedSpace B _ _ true
      not_stronglyConnectedSpace_of_functionallyHausdorffSpace⟩
  have : PseudocompactSpace Model := .of_surjective hc hs
  let := compactSpace_of_pseudocompact_metacompact (X := Model)
  exact LiphamDoubled.amalgam_not_lindelofSpace inferInstance

omit [TopologicalSpace B] in
/-- Cardinality of the loose amalgam bouquet. -/
theorem loose_cardinality :
    (#B ≤ 𝔠 → #(LooseOver B) = 𝔠) ∧ (#B = 2 ^ 𝔠 → #(LooseOver B) = 2 ^ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(LooseOver B) ≤ 2 ^ 𝔠) ∧ (#(LooseOver B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) ∧
    (#(LooseOver B) ≤ 𝔠 → #B ≤ 𝔠) := by
  rw [show #(LooseOver B) = max #B 𝔠 from
    SharpBouquet.size B _ _ true MetricZFC.cardinality_amalgam]
  exact ⟨max_eq_right, fun h ↦ by rw [h, max_eq_left (cantor _).le],
    fun h ↦ max_le h (cantor _).le, (le_max_left _ _).trans, (le_max_left _ _).trans⟩

end Nonempty

end LiphamAmalgam

namespace LiphamAmalgam

open PortBouquet LiphamDoubled LiphamSharp MetricZFC

/-- The bouquet of copies of the amalgam over `B` with the final topology. -/
abbrev FinalOver (B : Type*) := PortBouquet.Space B port

/-- The bouquet contains the core of the amalgam, also over the empty base. -/
instance (B : Type*) : Nonempty (FinalOver B) := ⟨PortBouquet.shared B port secondPort⟩

variable (B : Type*) [TopologicalSpace B] [Nonempty B]

private theorem neBot_port (r : ports) : (𝓝[≠] r.val).NeBot := neBot_of_preconnected _

/-- Separation axioms of the amalgam bouquet with the final topology. -/
theorem final_separation_transfers :
    (T2Space B → T2Space (FinalOver B)) ∧
    (T25Space B → T25Space (FinalOver B)) ∧ (T25Space (FinalOver B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (FinalOver B)) ∧
    (FunctionallyHausdorffSpace (FinalOver B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (FinalOver B)) ∧ (RegularSpace (FinalOver B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (FinalOver B)) ∧
    (CompletelyRegularSpace (FinalOver B) → CompletelyRegularSpace B) ∧
    (NormalSpace (FinalOver B) → NormalSpace B) ∧
    (ParacompactSpace (FinalOver B) → ParacompactSpace B) ∧ SemiregularSpace (FinalOver B) :=
  PortBouquet.separation_transfers B _ ports_closed secondPort neBot_port

omit [Nonempty B] in
/-- The amalgam bouquet over a normal base is normal. -/
theorem final_normalSpace [NormalSpace B] : NormalSpace (FinalOver B) := by
  let : NormalSpace (B ⊕ Other port) := normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.normalSpace ports_closed

omit [Nonempty B] in
/-- The amalgam bouquet over a paracompact normal base is paracompact. -/
theorem final_paracompactSpace [ParacompactSpace B] [NormalSpace B] :
    ParacompactSpace (FinalOver B) := by
  let : NormalSpace (B ⊕ Other port) := normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let : ParacompactSpace (B ⊕ Other port) :=
    paracompactSpace_sum_iff.mpr ⟨inferInstance, paracompactSpace_of_pseudoMetrizableSpace⟩
  exact PortAdjunction.paracompactSpace ports_closed

omit [Nonempty B] in
/-- The amalgam bouquet over a completely normal base is completely normal. -/
theorem final_completelyNormalSpace [CompletelyNormalSpace B] :
    CompletelyNormalSpace (FinalOver B) :=
  have : CompletelyNormalSpace (B ⊕ Other port) := inferInstance
  PortAdjunction.completelyNormalSpace ports_closed

omit [Nonempty B] in
/-- The amalgam bouquet over a perfectly normal base is perfectly normal. -/
theorem final_perfectlyNormalSpace [PerfectlyNormalSpace B] :
    PerfectlyNormalSpace (FinalOver B) := by
  let : PerfectlyNormalSpace (B ⊕ Other port) :=
    perfectlyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.perfectlyNormalSpace ports_closed

omit [Nonempty B] in
/-- Normality and related properties of the amalgam bouquet with the final topology. -/
theorem final_normality_transfers :
    (T1Space B → T1Space (FinalOver B)) ∧ (NormalSpace B → NormalSpace (FinalOver B)) ∧
    (NormalSpace B → ParacompactSpace B → ParacompactSpace (FinalOver B)) ∧
    (CompletelyNormalSpace B → CompletelyNormalSpace (FinalOver B)) ∧
    (CompletelyNormalSpace (FinalOver B) → CompletelyNormalSpace B) ∧
    (PerfectlyNormalSpace B → PerfectlyNormalSpace (FinalOver B)) ∧
    (PerfectlyNormalSpace (FinalOver B) → PerfectlyNormalSpace B) :=
  ⟨fun _ ↦ PortAdjunction.t1Space ports_closed, fun _ ↦ final_normalSpace B,
    fun _ _ ↦ final_paracompactSpace B, fun _ ↦ final_completelyNormalSpace B,
    fun _ ↦
      (PortBouquet.isClosedEmbedding_base B port ports_closed).isInducing.completelyNormalSpace,
    fun _ ↦ final_perfectlyNormalSpace B,
    fun _ ↦
      (PortBouquet.isClosedEmbedding_base B port ports_closed).isInducing.perfectlyNormalSpace⟩

/-- Convergence in the amalgam bouquet with the final topology. -/
theorem final_convergence_transfers :
    (CountablyTightSpace B → CountablyTightSpace (FinalOver B)) ∧
    (CountablyTightSpace (FinalOver B) → CountablyTightSpace B) ∧
    (SequentialSpace B → SequentialSpace (FinalOver B)) ∧
    (SequentialSpace (FinalOver B) → SequentialSpace B) ∧
    (T1Space B → FrechetUrysohnSpace (FinalOver B) → DiscreteTopology B) ∧
    (DiscreteTopology B → FrechetUrysohnSpace (FinalOver B)) ∧
    (FirstCountableTopology (FinalOver B) → Finite B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := PortBouquet.convergence_transfers B port ports_closed
    (neBot_port _)
  refine ⟨h₁, h₂, h₃, h₄, h₅, fun _ ↦ PortBouquet.frechet B port ports_closed, fun h ↦ ?_⟩
  by_contra hn
  have : Infinite B := not_finite_iff_infinite.mp hn
  exact PortBouquet.not_isCountablyGenerated_nhds_shared B port secondPort
    (fun _ hV hq ↦ exists_notMem_of_isOpen ports_closed not_isOpen_singleton hV hq) inferInstance

/-- Covering properties of the amalgam bouquet with the final topology. -/
theorem final_covering_transfers :
    (MetacompactSpace B → MetacompactSpace (FinalOver B)) ∧
    (MetacompactSpace (FinalOver B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (FinalOver B)) ∧
    (CountablyMetacompactSpace (FinalOver B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (FinalOver B)) ∧
    (CountablyParacompactSpace (FinalOver B) → CountablyParacompactSpace B) :=
  PortBouquet.covering_transfers B _ ports_closed

/-- A point removed from one copy of the amalgam leaves a connected set, so the bouquet has no
dispersion point. -/
theorem final_not_hasDispersionPoint : ¬HasDispersionPoint (FinalOver B) := by
  intro h
  obtain ⟨w, hw⟩ := h.exists_point
  have he := PortBouquet.embedding B port (Classical.arbitrary B)
  let c := PortBouquet.copy B port (Classical.arbitrary B)
  have hF : (c ⁻¹' {w}).Finite := (subsingleton_singleton.preimage he.injective).finite
  have hC := MetricZFC.Complete.isConnected_compl_finite MetricZFC.plan _ hF
  have hs := hw (c '' (c ⁻¹' {w})ᶜ) (by rintro _ ⟨y, hy, rfl⟩ h; exact hy h)
    (hC.isPreconnected.image c he.continuous.continuousOn)
  exact hF.infinite_compl.nontrivial.not_subsingleton
    (he.injective.subsingleton_image_iff.mp hs)

omit [Nonempty B] in
/-- The open part of each copy is mapped by an open map. -/
theorem final_isOpenMap_copy (b : B) :
    IsOpenMap fun z : (portsᶜ : Set Model) ↦ copy B port b z.val := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  intro t ht
  rw [show (fun z : (portsᶜ : Set Model) ↦ copy B port b z.val) '' t =
    copy B port b '' (Subtype.val '' t) by rw [← image_comp]; rfl]
  exact PortAdjunction.open_copy b (hPo.isOpenMap_subtypeVal t ht) (by
    rintro _ ⟨z, -, rfl⟩
    exact z.property)

/-- The amalgam bouquet with the final topology is a Baire space. -/
theorem final_baireSpace : BaireSpace (FinalOver B) := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  have : BaireSpace (portsᶜ : Set Model) := hPo.baireSpace
  refine baireSpace_of_dense_iUnion_range (fun b (z : (portsᶜ : Set Model)) ↦ copy B port b z.val)
    (fun b ↦ (PortAdjunction.continuous_copy b).comp continuous_subtypeVal)
    (final_isOpenMap_copy B) ?_
  refine dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨b, y, rfl⟩ := exists_copy B port x
  obtain ⟨z, hzO, hzP⟩ := exists_notMem_of_isOpen ports_closed not_isOpen_singleton
    (hO.preimage (PortAdjunction.continuous_copy b)) (show y ∈ _ from hx)
  exact ⟨_, hzO, mem_iUnion.mpr ⟨b, ⟨z, hzP⟩, rfl⟩⟩

omit [Nonempty B] in
/-- Over a totally disconnected base the shared ports form a countable dispersion set. -/
theorem final_hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (FinalOver B) := by
  have hD : ∀ k ∈ amalgamCore, (project B port ⁻¹' {k}).Subsingleton := by
    intro k hk x hx y hy
    have hkP : k ∈ ports := mem_insert_of_mem _ hk
    have hne : (⟨k, hkP⟩ : ports) ≠ port := fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rwa [← this])
    let q : Other port := ⟨⟨k, hkP⟩, hne⟩
    exact (eq_shared_of_project_eq B port q hx).trans (eq_shared_of_project_eq B port q hy).symm
  refine hasCountableDispersionSet_of_coreIntersection ?_
    (coreIntersection_of_light (continuous_project B port)
      (isTotallyDisconnected_fiber B port ports_closed) hD amalgam_coreIntersection)
  exact Set.Countable.mono (s₂ := ⋃ k ∈ amalgamCore, project B port ⁻¹' {k})
    (fun x hx ↦ mem_biUnion (x := project B port x) hx rfl)
    (amalgamCore_countable.biUnion fun k hk ↦ (hD k hk).countable)

/-- Dispersion, category and chains in the amalgam bouquet with the final topology. -/
theorem final_dispersion_transfers :
    (TotallyDisconnectedSpace B → BiconnectedSpace (FinalOver B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (FinalOver B)) ∧
    ¬HasDispersionPoint (FinalOver B) ∧ BaireSpace (FinalOver B) ∧
    ¬LindelofSpace (FinalOver B) ∧ ¬SeparableSpace (FinalOver B) ∧
    (¬∀ S : Set (Set (FinalOver B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧
    ¬PseudocompactSpace (FinalOver B) ∧ ¬StronglyConnectedSpace (FinalOver B) ∧
    ¬SequentiallyDiscreteSpace (FinalOver B) :=
  have hs : Function.Surjective (PortBouquet.project B port) :=
    PortBouquet.surjective_project B port
  have hc := PortBouquet.continuous_project B port
  ⟨fun _ ↦ (biconnected_no_dispersion B port ports_closed LiphamPort.ports_infinite
      (fun f hf ↦ (MetricZFC.Complete.isConnected_compl_finite MetricZFC.plan f hf).isPreconnected)
      ports_intersection).1, fun _ ↦ final_hasCountableDispersionSet B,
    final_not_hasDispersionPoint B, final_baireSpace B,
    fun _ ↦ amalgam_not_lindelofSpace (.of_continuous_surjective hc hs),
    fun _ ↦ MetricZFC.amalgam_not_separable (hs.denseRange.separableSpace hc),
    PortBouquet.not_countableChainCondition B _ fun h ↦
      amalgam_not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h),
    fun _ ↦ by
      have : PseudocompactSpace Model := .of_surjective hc hs
      let := compactSpace_of_pseudocompact_metacompact (X := Model)
      exact amalgam_not_lindelofSpace inferInstance,
    PortBouquet.not_stronglyConnectedSpace B _
      not_stronglyConnectedSpace_of_functionallyHausdorffSpace,
    PortBouquet.notSD B port not_sequentiallyDiscreteSpace_model⟩

omit [TopologicalSpace B] in
/-- Cardinality of the amalgam bouquet with the final topology. -/
theorem final_cardinality_transfers :
    (#B ≤ 𝔠 → #(FinalOver B) = 𝔠) ∧ (#B = 2 ^ 𝔠 → #(FinalOver B) = 2 ^ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(FinalOver B) ≤ 2 ^ 𝔠) ∧ (#(FinalOver B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) ∧
    (#(FinalOver B) ≤ 𝔠 → #B ≤ 𝔠) := by
  rw [show #(FinalOver B) = max #B 𝔠 from PortBouquet.size B _ MetricZFC.cardinality_amalgam]
  exact ⟨max_eq_right, fun h ↦ by rw [h, max_eq_left (cantor _).le],
    fun h ↦ max_le h (cantor _).le, (le_max_left _ _).trans, (le_max_left _ _).trans⟩

end LiphamAmalgam

end TopologyByExample
