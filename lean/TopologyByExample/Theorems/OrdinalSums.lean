/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.OrdinalCovering
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.CardinalBoundTransfers

/-!
# Sums and products of ordinal spaces

A compact ordinal space followed by an ordinal space is an ordinal space, and so is a sequence of
copies of a compact one. Applied to the initial ordinal `κ` of a cardinal of uncountable cofinality
these give the spaces `κ + 1`, `κ + 1 + κ + 1`, `κ + ω` and `κ * ω` up to homeomorphism, which
exhibit every combination of compactness, the Lindelöf property and the homeomorphism fixed-point
property that an ordinal space of cardinality `κ` can have.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

universe u v

namespace OrdinalTopologySpace

/-- The sum of a compact ordinal space and an ordinal space is an ordinal space. -/
theorem sum {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    (hX : OrdinalTopologySpace X) (hY : OrdinalTopologySpace Y) :
    OrdinalTopologySpace (X ⊕ Y) := by
  obtain ⟨_, _, _⟩ := hX.out
  obtain ⟨_, _, _⟩ := hY.out
  let : TopologicalSpace (X ⊕ₗ Y) := Preorder.topology _
  have : OrderTopology (X ⊕ₗ Y) := ⟨rfl⟩
  have : WellFoundedLT (X ⊕ₗ Y) := inferInstance
  let : SuccOrder (X ⊕ₗ Y) := SuccOrder.ofLinearWellFoundedLT _
  let f (x : X) : X ⊕ₗ Y := toLex (.inl x)
  let g (y : Y) : X ⊕ₗ Y := toLex (.inr y)
  have hf : StrictMono f := fun _ _ h ↦ Sum.Lex.inl_lt_inl_iff.mpr h
  have hg : StrictMono g := fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.mpr h
  have hfg (x y) : f x < g y := Sum.Lex.inl_lt_inr _ _
  have hc : (range f)ᶜ = range g := by
    ext z
    rcases z with z | z
    · exact ⟨fun h ↦ absurd ⟨z, rfl⟩ h, fun ⟨y, hy⟩ ↦ absurd hy (hfg z y).ne'⟩
    · exact ⟨fun _ ↦ ⟨z, rfl⟩, fun _ ⟨x, hx⟩ ↦ (hfg x z).ne hx⟩
  have hclopen : IsClopen (range f) := by
    rcases isEmpty_or_nonempty X with h | h
    · rw [range_eq_empty]; exact isClopen_empty
    obtain ⟨m, -, hm⟩ := (isCompact_univ (X := X)).exists_isGreatest univ_nonempty
    have : range f = Iic (f m) := by
      ext z
      constructor
      · rintro ⟨x, rfl⟩; exact hf.monotone (hm trivial)
      · intro hz
        by_contra h
        have : z ∈ range g := hc ▸ h
        obtain ⟨y, rfl⟩ := this
        exact (hfg m y).not_ge hz
    rw [this]; exact ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩
  have h1 : (range f).OrdConnected := ⟨by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ z hz
    by_contra h
    obtain ⟨y, rfl⟩ : z ∈ range g := hc ▸ h
    exact (hfg b y).not_ge hz.2⟩
  have h2 : (range g).OrdConnected := ⟨by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ z hz
    rw [← hc]
    rintro ⟨x, rfl⟩
    exact (hfg x a).not_ge hz.1⟩
  have ef : IsOpenEmbedding f := ⟨hf.isEmbedding_of_ordConnected h1, hclopen.isOpen⟩
  have eg : IsOpenEmbedding g := ⟨hg.isEmbedding_of_ordConnected h2, hc ▸ hclopen.compl.isOpen⟩
  have e : (X ⊕ Y) ≃ₜ (X ⊕ₗ Y) := (toLex : (X ⊕ Y) ≃ (X ⊕ₗ Y)).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨ef.continuous, eg.continuous⟩)
    (isOpenMap_sum.mpr ⟨ef.isOpenMap, eg.isOpenMap⟩)
  exact (Homeomorph.ordinalTopology_iff e).mpr ⟨inferInstance, inferInstance, inferInstance⟩

/-- The product of a compact ordinal space and a discrete ordinal space is an ordinal space. -/
theorem prod {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    [DiscreteTopology Y] (hX : OrdinalTopologySpace X) (hY : OrdinalTopologySpace Y) :
    OrdinalTopologySpace (X × Y) := by
  obtain ⟨_, _, _⟩ := hX.out
  obtain ⟨_, _, _⟩ := hY.out
  rcases isEmpty_or_nonempty X with h | h
  · exact OrdinalTopologySpace.of_countable_discrete
  let : TopologicalSpace (Y ×ₗ X) := Preorder.topology _
  have : OrderTopology (Y ×ₗ X) := ⟨rfl⟩
  let : SuccOrder (Y ×ₗ X) := SuccOrder.ofLinearWellFoundedLT _
  obtain ⟨m, -, hm⟩ := (isCompact_univ (X := X)).exists_isGreatest univ_nonempty
  let f (n : Y) (x : X) : Y ×ₗ X := toLex (n, x)
  have hf (n) : StrictMono (f n) := fun _ _ h ↦ Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩)
  have hr (n) : range (f n) = {z | (ofLex z).1 = n} := by
    ext z
    exact ⟨fun ⟨x, hx⟩ ↦ hx ▸ rfl, fun h ↦ ⟨(ofLex z).2, by subst h; rfl⟩⟩
  have hle (n : Y) : {z : Y ×ₗ X | (ofLex z).1 ≤ n} = Iic (f n m) := by
    ext z
    rw [mem_Iic, Prod.Lex.le_iff]
    exact ⟨fun h ↦ (lt_or_eq_of_le h).imp id fun h ↦ ⟨h, hm trivial⟩,
      fun h ↦ h.elim le_of_lt fun h ↦ h.1.le⟩
  have ho (n) : IsOpen (range (f n)) := by
    by_cases hn : ∃ d, d < n
    · obtain ⟨d, hd, hs⟩ := exists_Ioc_subset_of_mem_nhds ((isOpen_discrete {n}).mem_nhds rfl) hn
      have : range (f n) = Iic (f n m) ∩ (Iic (f d m))ᶜ := by
        rw [hr, ← hle, ← hle]
        ext z
        exact ⟨fun h ↦ ⟨le_of_eq h, fun h' ↦ (hd.trans_eq (Eq.symm h)).not_ge h'⟩,
          fun h ↦ hs ⟨not_le.mp h.2, h.1⟩⟩
      rw [this]; exact SuccOrder.isOpen_Iic.inter isClosed_Iic.isOpen_compl
    · have : range (f n) = Iic (f n m) := by
        rw [hr, ← hle]
        ext z
        exact ⟨le_of_eq, fun h ↦ le_antisymm h (le_of_not_gt fun h' ↦ hn ⟨_, h'⟩)⟩
      rw [this]; exact SuccOrder.isOpen_Iic
  have hc (n) : (range (f n)).OrdConnected := ⟨by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ z hz
    rw [hr]
    have h1 : n ≤ (ofLex z).1 := Prod.Lex.monotone_fst _ _ hz.1
    have h2 : (ofLex z).1 ≤ n := Prod.Lex.monotone_fst _ _ hz.2
    exact le_antisymm h2 h1⟩
  have ef (n) : IsOpenEmbedding (f n) := ⟨(hf n).isEmbedding_of_ordConnected (hc n), ho n⟩
  let t : X × Y ≃ Y ×ₗ X := (Equiv.prodComm X Y).trans toLex
  have e : (X × Y) ≃ₜ (Y ×ₗ X) := t.toHomeomorphOfContinuousOpen
    (continuous_prod_of_discrete_right.mpr fun n ↦ (ef n).continuous) (by
      intro W hW
      have : t '' W = ⋃ n, f n '' {x | (x, n) ∈ W} := by
        ext z
        simp only [mem_image, mem_iUnion]
        constructor
        · rintro ⟨⟨x, n⟩, h, rfl⟩; exact ⟨n, x, h, rfl⟩
        · rintro ⟨n, x, h, rfl⟩; exact ⟨(x, n), h, rfl⟩
      rw [this]
      exact isOpen_iUnion fun n ↦ (ef n).isOpenMap _ (hW.preimage (.prodMk_left n)))
  exact (Homeomorph.ordinalTopology_iff e).mpr ⟨inferInstance, inferInstance, inferInstance⟩

end OrdinalTopologySpace

/-- A point all of whose neighbourhoods are large, in a space whose other points have small
neighbourhoods, is fixed by every homeomorphism. -/
theorem hfpp_of_large_point {X : Type u} [TopologicalSpace X] (κ : Cardinal.{u}) (p : X)
    (hp : ∀ U ∈ 𝓝 p, κ ≤ #U) (hq : ∀ q ≠ p, ∃ U ∈ 𝓝 q, #U < κ) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun h ↦ ⟨p, ?_⟩⟩
  by_contra hne
  obtain ⟨U, hU, hlt⟩ := hq _ hne
  refine (hp (h ⁻¹' U) (h.continuous.continuousAt hU)).not_gt ?_
  exact (Cardinal.mk_preimage_equiv h.toEquiv U).trans_lt hlt

/-- The sum of a nonempty space with itself has a homeomorphism without fixed points. -/
theorem not_hfpp_sum_self {X : Type u} [TopologicalSpace X] [Nonempty X] :
    ¬ HomeomorphismFixedPointProperty (X ⊕ X) := by
  intro hf
  obtain ⟨x | x, hx⟩ := hf.out (Homeomorph.sumComm X X)
  · exact absurd hx (by simp)
  · exact absurd hx (by simp)

namespace InitialOrdinal

variable {κ : Cardinal.{0}}

/-- Proper initial segments are smaller than the initial ordinal. -/
theorem mk_Iic_lt (hκ : ℵ₀ ≤ κ) (x : InitialOrdinal κ) : #(Iic x) < κ := by
  have hc : #(InitialOrdinal κ) = κ := InitialOrdinal.cardinality
  refine (Cardinal.mk_Iic_lt x ?_ (hc.symm ▸ hκ)).trans_eq hc
  exact (congrArg Cardinal.ord hc).trans (Ordinal.type_toType _).symm

/-- Points of the initial ordinal have small neighbourhoods in the closed ordinal. -/
theorem exists_small_nhds (hκ : ℵ₀ ≤ κ) (x : InitialOrdinal κ) :
    ∃ U ∈ 𝓝 (x : OnePoint (InitialOrdinal κ)), #U < κ :=
  ⟨_, OnePoint.isOpenEmbedding_coe.isOpenMap.image_mem_nhds
      ((WellOrderTopology.open_initial x).mem_nhds (mem_Iic.mpr le_rfl)),
    mk_image_le.trans_lt (mk_Iic_lt hκ x)⟩

/-- Every neighbourhood of the last point of the closed ordinal is large. -/
theorem le_mk_of_mem_nhds_infty (hκ : ℵ₀ ≤ κ) (U : Set (OnePoint (InitialOrdinal κ)))
    (hU : U ∈ 𝓝 OnePoint.infty) : κ ≤ #U := by
  have : Infinite (InitialOrdinal κ) := infinite_iff.mpr (InitialOrdinal.cardinality.symm ▸ hκ)
  obtain ⟨K, ⟨-, hK⟩, hs⟩ :=
    (OnePoint.hasBasis_nhds_infty (X := InitialOrdinal κ)).mem_iff.mp hU
  obtain ⟨b, hb⟩ := hK.bddAbove
  have hc : #((Iic b)ᶜ : Set (InitialOrdinal κ)) = κ :=
    (mk_compl_of_infinite _ ((mk_Iic_lt hκ b).trans_eq
      InitialOrdinal.cardinality.symm)).trans InitialOrdinal.cardinality
  calc κ = #((Iic b)ᶜ : Set (InitialOrdinal κ)) := hc.symm
    _ = #((↑) '' (Iic b)ᶜ : Set (OnePoint (InitialOrdinal κ))) :=
      (mk_image_eq OnePoint.coe_injective).symm
    _ ≤ #U := mk_le_mk_of_subset
      (((image_mono (compl_subset_compl.mpr fun x h ↦ hb h)).trans subset_union_left).trans hs)

/-- The closed ordinal has the homeomorphism fixed-point property. -/
theorem onePoint_hfpp (hκ : ℵ₀ ≤ κ) :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal κ)) := by
  refine hfpp_of_large_point κ .infty (le_mk_of_mem_nhds_infty hκ) fun q hq ↦ ?_
  induction q using OnePoint.rec with
  | infty => exact absurd rfl hq
  | coe x => exact exists_small_nhds hκ x

/-- Adding a sequence of isolated points at the end keeps the fixed-point property. -/
theorem sum_naturals_hfpp (hκ : ℵ₀ ≤ κ) :
    HomeomorphismFixedPointProperty (OnePoint (InitialOrdinal κ) ⊕ ℕ) := by
  refine hfpp_of_large_point κ (.inl .infty) (fun U hU ↦ ?_) fun q hq ↦ ?_
  · exact (le_mk_of_mem_nhds_infty hκ _ (continuous_inl.continuousAt hU)).trans
      (mk_preimage_of_injective _ _ Sum.inl_injective)
  · rcases q with q | n
    · induction q using OnePoint.rec with
      | infty => exact absurd rfl hq
      | coe x =>
        obtain ⟨U, hU, hlt⟩ := exists_small_nhds hκ x
        exact ⟨_, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hU, mk_image_le.trans_lt hlt⟩
    · refine ⟨{.inr n}, ?_, by rw [mk_singleton]; exact one_lt_aleph0.trans_le hκ⟩
      rw [← image_singleton]
      exact IsOpenEmbedding.inr.isOpenMap.image_mem_nhds ((isOpen_discrete _).mem_nhds rfl)

/-- An initial ordinal of uncountable cofinality is not Lindelöf. -/
theorem not_lindelof (hκ : ℵ₀ < κ.ord.cof) : ¬ LindelofSpace (InitialOrdinal κ) := by
  intro h
  have hk : ℵ₀ ≤ κ := hκ.le.trans (Ordinal.cof_ord_le κ)
  obtain ⟨t, ht, hu⟩ := isLindelof_univ.elim_nhds_subcover (fun x : InitialOrdinal κ ↦ Iic x)
    fun x _ ↦ (WellOrderTopology.open_initial x).mem_nhds (mem_Iic.mpr le_rfl)
  have hle : #(⋃ x ∈ t, Iic x) ≤ sum fun x : t ↦ #(Iic x.val) := by
    rw [biUnion_eq_iUnion]; exact mk_iUnion_le_sum_mk
  have hs : ⨆ x : t, #(Iic x.val) < κ :=
    Cardinal.iSup_lt_of_lt_cof_ord ((le_aleph0_iff_set_countable.mpr ht).trans_lt hκ)
      fun x ↦ mk_Iic_lt hk x
  have hall : #(InitialOrdinal κ) ≤ sum fun x : t ↦ #(Iic x.val) := by
    rw [← mk_univ]; exact (mk_le_mk_of_subset hu.2).trans hle
  refine (hall.trans (sum_le_mk_mul_iSup _)).not_gt ?_
  rw [InitialOrdinal.cardinality]
  exact mul_lt_of_lt hk (((le_aleph0_iff_set_countable.mpr ht).trans_lt hκ).trans_le
    (Ordinal.cof_ord_le κ)) hs
/-- The successor of `2 ^ 𝔠` lies below every measurable cardinal. -/
theorem below_measurable_successor : BelowMeasurable (InitialOrdinal (Order.succ (2 ^ 𝔠))) := by
  refine BelowMeasurable.of_le (B := Set (Set (Set ℕ))) ?_
    (.powerset (.powerset (.powerset .of_countable)))
  rw [InitialOrdinal.cardinality, mk_set, mk_set, mk_set, mk_nat, Order.succ_le_iff]
  exact Cardinal.cantor _
end InitialOrdinal

end TopologyByExample
