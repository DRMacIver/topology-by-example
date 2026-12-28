/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.OpenProblems.Resolved.PartitionTree
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import Mathlib.Topology.Order.Completion

/-!
# Monotone Lindelöfness of Souslin lines

Every generalized ordered space with the countable chain condition is hereditarily monotonically
Lindelöf. This has the following consequences for questions of Bennett and Lutzer.

* A perfect monotonically Lindelöf generalized ordered space is hereditarily Lindelöf, hence has
  the countable chain condition, so all its subspaces are monotonically Lindelöf (TBE-OP-4636).
* The Dedekind completion of a Souslin line is a compact Souslin line, and it is hereditarily
  monotonically Lindelöf (TBE-OP-3821).
* If there is a Souslin line, then it is a perfect, hereditarily monotonically Lindelöf ordered
  space which is not separable, and no Souslin line fails to be monotonically Lindelöf. This
  refutes the statements of TBE-OP-2658, TBE-OP-2669 and TBE-OP-4107 from the consistent
  hypothesis that there is a binary Souslin tree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SouslinMonotone

open Opit2Ch01To17

private abbrev CCC (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem ccc_iff {X : Type} [TopologicalSpace X] : topCellularity X ≤ ℵ₀ ↔ CCC X := by
  constructor
  · intro h S hS hd
    have hb : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
        (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} :=
      ⟨#(Set X), by rintro _ ⟨R, -, -, rfl⟩; exact Cardinal.mk_set_le R⟩
    exact Cardinal.le_aleph0_iff_set_countable.mp ((le_csSup hb ⟨S, hS, hd, rfl⟩).trans h)
  · intro h
    refine csSup_le' ?_
    rintro _ ⟨𝒰, hU, hd, rfl⟩
    exact Cardinal.le_aleph0_iff_set_countable.mpr (h 𝒰 hU hd)

private theorem go {X : Type} [TopologicalSpace X] (h : IsGOSpace X) :
    GeneralizedOrderedSpace X := by
  obtain ⟨_, o, B, hb, hc⟩ := h
  refine ⟨o, fun x U hu => ?_⟩
  obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp hu
  exact ⟨V, (hb.isOpen hv).mem_nhds hx, hc V hv, hs⟩

private theorem isGOSpace_of_order {X : Type} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] : IsGOSpace X := by
  refine ⟨inferInstance, inferInstance, {U | IsOpen U ∧ OrdConnected U}, ?_, fun U hU => hU.2⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU => hU.1) fun x U hx hU => ?_
  obtain ⟨V, hV, hVc, hxV, hVU⟩ := exists_isOpen_ordConnected_mem_subset hU hx
  exact ⟨V, ⟨hV, hVc⟩, hxV, hVU⟩

private theorem goSpace_of_isLots {X : Type} [TopologicalSpace X] (h : IsLots X) :
    GeneralizedOrderedSpace X := by
  obtain ⟨o, ho⟩ := h
  exact go isGOSpace_of_order

/-- Souslin lines are hereditarily monotonically Lindelöf. -/
private theorem souslin_monotone {X : Type} [TopologicalSpace X] (h : IsSouslinLine X) (Y : Set X) :
    IsMonotonicallyLindelof Y := by
  have := goSpace_of_isLots h.1
  exact PartitionTree.monotonicallyLindelof (ccc_iff.mp h.2.1) Y

private theorem monotone_of_univ {X : Type} [TopologicalSpace X]
    (h : IsMonotonicallyLindelof (univ : Set X)) : IsMonotonicallyLindelof X := by
  obtain ⟨r, hr, hm⟩ := h
  let e : (univ : Set X) ≃ₜ X := Homeomorph.Set.univ X
  let a : Set (Set X) → Set (Set (univ : Set X)) := fun 𝒰 => (fun U => e ⁻¹' U) '' 𝒰
  have ha (𝒰 : Set (Set X)) (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
      (∀ U ∈ a 𝒰, IsOpen U) ∧ ⋃₀ a 𝒰 = univ := by
    constructor
    · rintro _ ⟨U, hU, rfl⟩
      exact (ho U hU).preimage e.continuous
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨U, hU, hx⟩ := (hc.symm ▸ mem_univ (e x) : e x ∈ ⋃₀ 𝒰)
      exact ⟨_, ⟨U, hU, rfl⟩, hx⟩
  refine ⟨fun 𝒰 => (fun V => e '' V) '' r (a 𝒰), fun 𝒰 ho hc => ?_, ?_⟩
  · obtain ⟨h1, h2, h3⟩ := hr (a 𝒰) (ha 𝒰 ho hc).1 (ha 𝒰 ho hc).2
    refine ⟨h1.image _, ?_, ?_⟩
    · rintro _ ⟨V, hV, rfl⟩
      obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := h2 V hV
      exact ⟨e.isOpenMap V hVo, U, hU, image_subset_iff.mpr hVU⟩
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨V, hV, hx⟩ := (h3.symm ▸ mem_univ (e.symm x) : e.symm x ∈ ⋃₀ r (a 𝒰))
      exact ⟨_, ⟨V, hV, rfl⟩, ⟨_, hx, e.apply_symm_apply x⟩⟩
  · rintro 𝒰 𝒱 ho hc ho' hc' href _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hVW⟩ := hm (a 𝒰) (a 𝒱) (ha 𝒰 ho hc).1 (ha 𝒰 ho hc).2 (ha 𝒱 ho' hc').1
      (ha 𝒱 ho' hc').2 (by
        rintro _ ⟨U, hU, rfl⟩
        obtain ⟨W, hW, hUW⟩ := href U hU
        exact ⟨_, ⟨W, hW, rfl⟩, preimage_mono hUW⟩) V hV
    exact ⟨_, ⟨W, hW, rfl⟩, image_mono hVW⟩

/-! ### Perfect monotonically Lindelöf spaces -/

private theorem lindelof {X : Type} [TopologicalSpace X] (h : IsMonotonicallyLindelof X) :
    LindelofSpace X := by
  obtain ⟨r, hr, -⟩ := h
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc => ?_⟩
  obtain ⟨hd, hs, hu⟩ := hr (range U) (by rintro _ ⟨i, rfl⟩; exact ho i)
    (by rw [sUnion_range]; exact eq_univ_of_univ_subset hc)
  have pick (V : r (range U)) : ∃ i, V.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := (hs V V.property).2
    exact ⟨i, hsub⟩
  choose f hf using pick
  have := hd.to_subtype
  refine ⟨range f, countable_range _, fun x hx => ?_⟩
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hu.symm ▸ hx : x ∈ ⋃₀ r (range U))
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : r (range U)), hf _ hxv⟩

/-- All subspaces of a perfect monotonically Lindelöf generalized ordered space are monotonically
Lindelöf. -/
theorem op4636 : GeneralAndOrdered.BennettLutzerSubspacePerfectMonotonicallyLindelofGO := by
  intro X _ hg hp hl Y
  have := go hg
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have : PerfectlyNormalSpace X := ⟨fun {_} => hp _⟩
  have := lindelof hl
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact PartitionTree.monotonicallyLindelof
    countableChainCondition_of_hereditarilyLindelofSpace Y

/-! ### The completion of a Souslin line -/

section Completion

variable {S : Type} [LinearOrder S] [TopologicalSpace S] [OrderTopology S]

private noncomputable instance : TopologicalSpace (DedekindCut S) := Preorder.topology _

private instance : OrderTopology (DedekindCut S) := ⟨rfl⟩

private theorem isEmbedding_principal :
    IsEmbedding (DedekindCut.principal : S → DedekindCut S) := by
  refine ⟨isInducing_iff_nhds.mpr fun x => le_antisymm
    (DedekindCut.continuous_principal.tendsto x).le_comap ?_, fun _ _ h =>
      DedekindCut.principal_inj.mp h⟩
  rw [nhds_eq_order x]
  refine le_inf (le_iInf₂ fun a ha => le_principal_iff.mpr ?_)
    (le_iInf₂ fun a ha => le_principal_iff.mpr ?_)
  · refine mem_comap.mpr ⟨Ioi (DedekindCut.principal a),
      isOpen_Ioi.mem_nhds (DedekindCut.principal_lt_principal.mpr ha), fun y hy => ?_⟩
    exact DedekindCut.principal_lt_principal.mp hy
  · refine mem_comap.mpr ⟨Iio (DedekindCut.principal a),
      isOpen_Iio.mem_nhds (DedekindCut.principal_lt_principal.mpr ha), fun y hy => ?_⟩
    exact DedekindCut.principal_lt_principal.mp hy

omit [TopologicalSpace S] [OrderTopology S] in
private theorem denseRange_principal [Nonempty S] :
    DenseRange (DedekindCut.principal : S → DedekindCut S) := by
  intro c
  refine mem_closure_iff_nhds.mpr fun U hU => ?_
  by_cases hl : ∃ a, a < c
  · obtain ⟨a, ha, haU⟩ := exists_Ioc_subset_of_mem_nhds hU hl
    obtain ⟨s, h1, h2⟩ := DedekindCut.lt_iff_exists.mp ha
    exact ⟨_, haU ⟨h1, h2⟩, s, rfl⟩
  · by_cases hr : ∃ b, c < b
    · obtain ⟨b, hb, hbU⟩ := exists_Ico_subset_of_mem_nhds hU hr
      obtain ⟨s, h1, h2⟩ := DedekindCut.lt_iff_exists'.mp hb
      exact ⟨_, hbU ⟨h1, h2⟩, s, rfl⟩
    · push Not at hl hr
      obtain ⟨s⟩ := (inferInstance : Nonempty S)
      have : DedekindCut.principal s = c := le_antisymm (hr _) (hl _)
      exact ⟨c, mem_of_mem_nhds hU, s, this⟩

private theorem compact_line (hc : CCC S) (hs : ¬ SeparableSpace S) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ IsSouslinLine X := by
  have : Nonempty S := by
    by_contra h
    have := not_nonempty_iff.mp h
    exact hs inferInstance
  have hd := denseRange_principal (S := S)
  refine ⟨DedekindCut S, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, ?_, ?_⟩
  · refine ccc_iff.mpr fun 𝒰 hU hdis => ?_
    let p : DedekindCut S → Prop := fun _ => True
    have hne (U : Set (DedekindCut S)) (h : U ∈ 𝒰) :
        ((DedekindCut.principal : S → DedekindCut S) ⁻¹' U).Nonempty := by
      obtain ⟨_, hx, s, rfl⟩ := hd.inter_open_nonempty U (hU U h).1 (hU U h).2
      exact ⟨s, hx⟩
    have hdis' {U V : Set (DedekindCut S)} (hU' : U ∈ 𝒰) (hV : V ∈ 𝒰) (hUV : U ≠ V) :
        Disjoint ((DedekindCut.principal : S → DedekindCut S) ⁻¹' U)
          (DedekindCut.principal ⁻¹' V) := (hdis hU' hV hUV).preimage _
    refine countable_of_injective_of_countable_image
      (f := fun U => (DedekindCut.principal : S → DedekindCut S) ⁻¹' U) ?_ (hc _ ?_ ?_)
    · intro U hU' V hV h
      by_contra hUV
      obtain ⟨x, hx⟩ := hne U hU'
      have hx' : x ∈ (DedekindCut.principal : S → DedekindCut S) ⁻¹' V := (Set.ext_iff.mp h x).mp hx
      exact disjoint_left.mp (hdis' hU' hV hUV) hx hx'
    · rintro _ ⟨U, hU', rfl⟩
      exact ⟨(hU U hU').1.preimage DedekindCut.continuous_principal, hne U hU'⟩
    · rintro _ ⟨U, hU', rfl⟩ _ ⟨V, hV, rfl⟩ hne
      exact hdis' hU' hV fun h => hne (h ▸ rfl)
  · intro h
    have : GeneralizedOrderedSpace (DedekindCut S) := go isGOSpace_of_order
    have : HereditarilySeparableSpace (DedekindCut S) :=
      GeneralizedOrderedSpace.hereditarilySeparable
    have hr : SeparableSpace (range (DedekindCut.principal : S → DedekindCut S)) :=
      HereditarilySeparableSpace.out _
    exact hs (isEmbedding_principal.toHomeomorph.symm.surjective.denseRange.separableSpace
      isEmbedding_principal.toHomeomorph.symm.continuous)

end Completion

/-- If there is a Souslin line, then there is a compact Souslin line that is hereditarily
monotonically Lindelöf. -/
theorem op3821 : BennettLutzerSouslinLineImpliesCompactHMLSouslinLine := by
  rintro ⟨S, _, ⟨o, ho⟩, hc, hs⟩
  obtain ⟨X, t, hK, hX⟩ := compact_line (ccc_iff.mp hc) hs
  exact ⟨X, t, hK, hX, souslin_monotone hX⟩

/-! ### Consequences of the existence of a Souslin line -/

open SuslinLine SuslinProductCone

private theorem interval_souslin (h : ExistsBinarySouslinTree) : IsSouslinLine (Interval h) := by
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact ⟨⟨inferInstance, inferInstance⟩,
    ccc_iff.mpr countableChainCondition_of_hereditarilyLindelofSpace, interval_not_separable h⟩

/-- If there is a binary Souslin tree, then some perfect monotonically Lindelöf generalized ordered
space is not separable. -/
theorem op2658 (h : ExistsBinarySouslinTree) :
    ¬ GeneralAndOrdered.BennettLutzerPerfectMonotonicallyLindelofGOSeparable := by
  intro H
  have hS := interval_souslin h
  exact interval_not_separable h (H (Interval h) isGOSpace_of_order
    (fun F hF => PerfectlyNormalSpace.closed_gdelta hF)
    (monotone_of_univ (souslin_monotone hS univ)))

/-- If there is a binary Souslin tree, then some hereditarily monotonically Lindelöf generalized
ordered space is not separable. -/
theorem op2669 (h : ExistsBinarySouslinTree) :
    ¬ BennettLutzerHereditarilyMonotonicallyLindelofGOSeparable := fun H =>
  interval_not_separable h (H (Interval h) isGOSpace_of_order
    (souslin_monotone (interval_souslin h)))

/-- If there is a binary Souslin tree, then there are Souslin lines, and all of them are
monotonically Lindelöf. -/
theorem op4107 (h : ExistsBinarySouslinTree) :
    ¬ BennettLutzerSouslinLineImpliesNonMLSouslinLine := by
  intro H
  obtain ⟨X, _, hX, hn⟩ := H ⟨Interval h, inferInstance, interval_souslin h⟩
  exact hn (monotone_of_univ (souslin_monotone hX univ))

end TopologyByExample.OpenProblems.Resolved.SouslinMonotone
