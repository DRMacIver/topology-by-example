/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart03
public import TopologyByExample.Cardinals.ConsolidatedPart04
import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.ProdLex

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart05`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.SpacesGchSuccessors
section _Consolidated_001

/-!
# Successor-Cardinal and Split-Lexicographic Families for the Classic Six

This module adds three families completing Phases 1C, 2, and 3 of the GCH-core resolution:

1. **`FinalSegTop κ φ`**: the final-segment topology on `(Order.succ κ).ord.ToType` induced by an
   injective cofinally dense map `φ : (Order.succ κ).ord.ToType → Y` into a `T₂` space `Y`.
   - **`FinalSegCantor κ`** (`ℵ₀ ≤ κ`, target `CantorCube κ`): realizes
     `(ℵ₀, Order.succ κ, Order.succ κ, κ, κ, Order.succ κ)` in pure ZFC.
     At `κ = ℵ₀` under `CH` (`𝔠 = ℵ₁`), this gives `(ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠)`.
   - **`FinalSegBaire κ`** (`ℵ₀ ≤ κ`, `Order.succ κ ≤ κ ^ ℵ₀`, target `BaireSpace κ`): realizes
     `(κ, Order.succ κ, Order.succ κ, κ, ℵ₀, Order.succ κ)` in pure ZFC (instantiated at
     `κ = bethOmega`, where `Order.succ bethOmega ≤ bethOmega ^ ℵ₀` in pure ZFC).
2. **`SplitLexCube κ`**: the double-arrow lexicographic cube `(κ.ord.ToType → Bool) × Bool` with
   the order topology. It is compact Hausdorff of cardinality `2 ^ κ`, has `κ` isolated points,
   has density `≤ κ` whenever `∀ a < κ.ord, 2 ^ a.card ≤ κ` (which holds at `κ = ℵ₁` under `CH`
   and at every infinite successor cardinal under `GCH`), and its square
   `SplitLexCube κ × SplitLexCube κ` carries a `DiscreteWitness` of full size `2 ^ κ` along the
   anti-diagonal. Applying `IndepTailApex` yields `(κ, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal Topology

namespace TopologyByExample.Cardinals

/-! ### Part 1: Ordinal Initial-Segment Helpers and `FinalSegTop κ φ` -/

/-- `Type 0` index of order type `(Order.succ κ).ord`, of cardinality `Order.succ κ`. -/
abbrev SuccOrdIdx (κ : Cardinal.{0}) : Type :=
  (Order.succ κ).ord.ToType

/-- `Type 0` index of order type `κ.ord`, of cardinality `κ`. -/
abbrev OrdIdx (κ : Cardinal.{0}) : Type :=
  κ.ord.ToType

/-- Underlying ordinal `< (Order.succ κ).ord` of `α : SuccOrdIdx κ`. -/
noncomputable def ordOf {κ : Cardinal.{0}} (α : SuccOrdIdx κ) : Ordinal.{0} :=
  ((Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm α).val

/-- Construct `SuccOrdIdx κ` from an ordinal `< (Order.succ κ).ord`. -/
noncomputable def ofOrd {κ : Cardinal.{0}} (a : Ordinal.{0}) (ha : a < (Order.succ κ).ord) :
    SuccOrdIdx κ :=
  (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ) ⟨a, ha⟩

theorem ordOf_lt {κ : Cardinal.{0}} (α : SuccOrdIdx κ) :
    ordOf α < (Order.succ κ).ord :=
  ((Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm α).property

@[simp]
theorem ordOf_ofOrd {κ : Cardinal.{0}} (a : Ordinal.{0}) (ha : a < (Order.succ κ).ord) :
    ordOf (ofOrd a ha) = a := by
  simp [ordOf, ofOrd]

@[simp]
theorem ofOrd_ordOf {κ : Cardinal.{0}} (α : SuccOrdIdx κ) :
    ofOrd (ordOf α) (ordOf_lt α) = α := by
  simp [ordOf, ofOrd]

theorem ordOf_injective {κ : Cardinal.{0}} : Injective (ordOf (κ := κ)) := by
  intro α β h
  have h1 : (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm α =
      (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm β :=
    Subtype.ext h
  exact (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm.injective h1

theorem ordOf_le_iff {κ : Cardinal.{0}} {α β : SuccOrdIdx κ} :
    ordOf α ≤ ordOf β ↔ α ≤ β := by
  let e : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ := Ordinal.ToType.mk
  change e.symm α ≤ e.symm β ↔ α ≤ β
  exact e.symm.le_iff_le

theorem ordOf_lt_iff {κ : Cardinal.{0}} {α β : SuccOrdIdx κ} :
    ordOf α < ordOf β ↔ α < β := by
  let e : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ := Ordinal.ToType.mk
  change e.symm α < e.symm β ↔ α < β
  exact e.symm.lt_iff_lt

theorem mk_succOrdIdx (κ : Cardinal.{0}) : #(SuccOrdIdx κ) = Order.succ κ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

theorem mk_ordIdx (κ : Cardinal.{0}) : #(OrdIdx κ) = κ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

/-- Underlying ordinal `< κ.ord` of `α : OrdIdx κ`. -/
noncomputable def ordOfK {κ : Cardinal.{0}} (α : OrdIdx κ) : Ordinal.{0} :=
  ((Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ).symm α).val

/-- Construct `OrdIdx κ` from an ordinal `< κ.ord`. -/
noncomputable def ofOrdK {κ : Cardinal.{0}} (a : Ordinal.{0}) (ha : a < κ.ord) :
    OrdIdx κ :=
  (Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ) ⟨a, ha⟩

theorem ordOfK_lt {κ : Cardinal.{0}} (α : OrdIdx κ) : ordOfK α < κ.ord :=
  ((Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ).symm α).property

@[simp]
theorem ordOfK_ofOrdK {κ : Cardinal.{0}} (a : Ordinal.{0}) (ha : a < κ.ord) :
    ordOfK (ofOrdK a ha) = a := by
  simp [ordOfK, ofOrdK]

theorem ordOfK_injective {κ : Cardinal.{0}} : Injective (ordOfK (κ := κ)) := by
  intro α β h
  have h1 : (Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ).symm α =
      (Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ).symm β := Subtype.ext h
  exact (Ordinal.ToType.mk : Set.Iio κ.ord ≃o OrdIdx κ).symm.injective h1

theorem card_ordOf_le {κ : Cardinal.{0}} (α : SuccOrdIdx κ) : (ordOf α).card ≤ κ :=
  Order.lt_succ_iff.mp (Cardinal.lt_ord.mp (ordOf_lt α))

/-- Every subset of `SuccOrdIdx κ` of cardinality `≤ κ` is strictly bounded above in
`SuccOrdIdx κ`. -/
theorem exists_strict_upper_bound_succOrdIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {D : Set (SuccOrdIdx κ)} (hD : #D ≤ κ) :
    ∃ γ : SuccOrdIdx κ, ∀ α ∈ D, α < γ := by
  have hreg : (Order.succ κ).IsRegular := Cardinal.isRegular_succ hκ
  have hsup : (⨆ d : D, ordOf d.val) < (Order.succ κ).ord := by
    refine Ordinal.lift_iSup_lt_of_lt_cof ?_ (fun d ↦ ordOf_lt d.val)
    rw [Cardinal.lift_id, Ordinal.lift_id, hreg.cof_ord]
    exact hD.trans_lt (Order.lt_succ κ)
  have hlim : Order.IsSuccLimit (Order.succ κ).ord :=
    Cardinal.isSuccLimit_ord (hκ.trans (Order.le_succ κ))
  have hsucc : Order.succ (⨆ d : D, ordOf d.val) < (Order.succ κ).ord := hlim.succ_lt hsup
  refine ⟨ofOrd (Order.succ (⨆ d : D, ordOf d.val)) hsucc, fun α hαD ↦ ?_⟩
  rw [← ordOf_lt_iff, ordOf_ofOrd]
  exact (Ordinal.le_iSup (fun d : D ↦ ordOf d.val) ⟨α, hαD⟩).trans_lt (Order.lt_succ _)

/-- The final-segment topology on `SuccOrdIdx κ` induced by `φ : SuccOrdIdx κ → Y`:
a set `U` is open iff every `α ∈ U` has an open neighbourhood `V` of `φ α` in `Y` such that
`{β ≥ α | φ β ∈ V} ⊆ U`. -/
structure FinalSegTop (κ : Cardinal.{0}) {Y : Type} (φ : SuccOrdIdx κ → Y) : Type where
  /-- The underlying ordinal index `< (Order.succ κ).ord`. -/
  idx : SuccOrdIdx κ

namespace FinalSegTop

variable {κ : Cardinal.{0}} {Y : Type} [TopologicalSpace Y] {φ : SuccOrdIdx κ → Y}

omit [TopologicalSpace Y] in
theorem idx_injective : Injective (idx (κ := κ) (φ := φ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

instance : TopologicalSpace (FinalSegTop κ φ) where
  IsOpen U :=
    ∀ x ∈ U, ∃ V : Set Y, IsOpen V ∧ φ x.idx ∈ V ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

theorem isOpen_iff {U : Set (FinalSegTop κ φ)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set Y, IsOpen V ∧ φ x.idx ∈ V ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ V → y ∈ U := Iff.rfl

theorem continuous_map : Continuous (fun x : FinalSegTop κ φ ↦ φ x.idx) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact fun x hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

theorem isOpen_tail_inter (α : SuccOrdIdx κ) {V : Set Y} (hV : IsOpen V) :
    IsOpen {y : FinalSegTop κ φ | α ≤ y.idx ∧ φ y.idx ∈ V} := by
  rw [isOpen_iff]
  intro x hx
  exact ⟨V, hV, hx.2, fun y hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

theorem isOpen_tail (α : SuccOrdIdx κ) :
    IsOpen {y : FinalSegTop κ φ | α ≤ y.idx} := by
  have hEq : {y : FinalSegTop κ φ | α ≤ y.idx} =
      {y : FinalSegTop κ φ | α ≤ y.idx ∧ φ y.idx ∈ (Set.univ : Set Y)} := by
    ext y; simp
  rw [hEq]
  exact isOpen_tail_inter α isOpen_univ

theorem t2Space_of_injective [T2Space Y] (hinj : Injective φ) :
    T2Space (FinalSegTop κ φ) where
  t2 a b hne := by
    have hne' : φ a.idx ≠ φ b.idx := fun h ↦ hne (idx_injective (hinj h))
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation hne'
    exact ⟨(fun x ↦ φ x.idx) ⁻¹' U, (fun x ↦ φ x.idx) ⁻¹' V,
      hU.preimage continuous_map, hV.preimage continuous_map, ha, hb, hdisj.preimage _⟩

omit [TopologicalSpace Y] in
theorem infinite (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : Infinite (FinalSegTop κ φ) := by
  have hinf : Infinite (SuccOrdIdx κ) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_succOrdIdx]
    exact hκ.trans (Order.le_succ κ)
  exact Infinite.of_injective FinalSegTop.mk fun _ _ h ↦ congrArg idx h

omit [TopologicalSpace Y] in
theorem card_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (FinalSegTop κ φ) = Order.succ κ := by
  have : Infinite (FinalSegTop κ φ) := infinite hκ
  rw [card_eq_mk]
  have e : FinalSegTop κ φ ≃ SuccOrdIdx κ := ⟨idx, FinalSegTop.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, mk_succOrdIdx]

theorem density_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (FinalSegTop κ φ) = Order.succ κ := by
  have : Infinite (FinalSegTop κ φ) := infinite hκ
  refine le_antisymm ((density_le_card _).trans (card_eq hκ).le) ?_
  by_contra hlt
  push Not at hlt
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (FinalSegTop κ φ)
  have hDle : #(idx '' D) ≤ κ :=
    Cardinal.mk_image_le.trans (hDcard.trans (Order.lt_succ_iff.mp hlt))
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hκ hDle
  obtain ⟨x, hxTail, hxD⟩ := dense_iff_inter_open.mp hD {y | γ ≤ y.idx} (isOpen_tail γ)
    ⟨⟨γ⟩, (le_rfl : γ ≤ γ)⟩
  exact not_lt.mpr hxTail (hγ x.idx ⟨x, hxD, rfl⟩)

theorem character_le : character (FinalSegTop κ φ) ≤ character Y := by
  rw [character_le_iff (aleph0_le_character Y)]
  intro x
  obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (φ x.idx)
  let ℬx : Set (Set (FinalSegTop κ φ)) :=
    (fun b ↦ {y : FinalSegTop κ φ | x.idx ≤ y.idx ∧ φ y.idx ∈ b}) '' ℬ
  refine ⟨ℬx, ?_, ?_, ?_⟩
  · rintro _ ⟨b, hbℬ, rfl⟩
    exact ⟨isOpen_tail_inter x.idx (hopen b hbℬ).1, ⟨le_rfl, (hopen b hbℬ).2⟩⟩
  · intro U hU hxU
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hbℬ, hbV⟩ := hbase V hV hxV
    exact ⟨{y | x.idx ≤ y.idx ∧ φ y.idx ∈ b}, ⟨b, hbℬ, rfl⟩,
      fun y hy ↦ hsub y hy.1 (hbV hy.2)⟩
  · exact Cardinal.mk_image_le.trans (hcard.le.trans (localCharacter_le_character (φ x.idx)))

theorem lindelofDegree_le_weight : lindelofDegree (FinalSegTop κ φ) ≤ weight Y := by
  rw [lindelofDegree_le_iff (aleph0_le_weight Y)]
  intro 𝒰 h𝒰open h𝒰cov
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight Y
  let good (b : ℬ) : Prop :=
    ∃ α : SuccOrdIdx κ, ∃ U ∈ 𝒰, ∀ y : FinalSegTop κ φ, α ≤ y.idx → φ y.idx ∈ b.val → y ∈ U
  let goodSet (b : ℬ) : Set (SuccOrdIdx κ) :=
    {α | ∃ U ∈ 𝒰, ∀ y : FinalSegTop κ φ, α ≤ y.idx → φ y.idx ∈ b.val → y ∈ U}
  have hpick_ex : ∀ b : {b : ℬ // good b},
      ∃ U ∈ 𝒰, ∀ α ∈ goodSet b.val, ∀ y : FinalSegTop κ φ, α ≤ y.idx → φ y.idx ∈ b.val.val →
        y ∈ U := by
    intro b
    have hne : (goodSet b.val).Nonempty := b.property
    let m := WellFounded.min wellFounded_lt (goodSet b.val) hne
    have hm : m ∈ goodSet b.val := WellFounded.min_mem wellFounded_lt (goodSet b.val) hne
    rcases hm with ⟨U, hU𝒰, hUsub⟩
    refine ⟨U, hU𝒰, fun α hα y hαy hyb ↦ hUsub y ?_ hyb⟩
    have hmle : m ≤ α :=
      not_lt.mp (WellFounded.not_lt_min wellFounded_lt (goodSet b.val) hα)
    exact hmle.trans hαy
  choose pickU hpickU_mem hpickU_cov using hpick_ex
  refine ⟨range pickU, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl⟩; exact hpickU_mem b
  · exact Cardinal.mk_range_le.trans ((Cardinal.mk_subtype_le _).trans hℬcard)
  · ext x; simp only [mem_sUnion, mem_univ, iff_true]
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ x) with ⟨U, hU𝒰, hxU⟩
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (h𝒰open U hU𝒰) x hxU
    obtain ⟨b, hbℬ, hxb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hxV)
    have hgood : good ⟨b, hbℬ⟩ := ⟨x.idx, U, hU𝒰, fun y hxy hyb ↦ hsub y hxy (hbV hyb)⟩
    refine ⟨pickU ⟨⟨b, hbℬ⟩, hgood⟩, ⟨⟨⟨b, hbℬ⟩, hgood⟩, rfl⟩, ?_⟩
    exact hpickU_cov ⟨⟨b, hbℬ⟩, hgood⟩ x.idx
      ⟨U, hU𝒰, fun y hxy hyb ↦ hsub y hxy (hbV hyb)⟩ x le_rfl hxb

theorem cellularity_le_weight_of_cofinal
    (hcof : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ α : SuccOrdIdx κ, ∃ β ≥ α, φ β ∈ V) :
    cellularity (FinalSegTop κ φ) ≤ weight Y := by
  rw [cellularity_le_iff (aleph0_le_weight Y)]
  intro 𝒮 h𝒮open h𝒮disj
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight Y
  have hpick : ∀ U : 𝒮, ∃ (α : SuccOrdIdx κ) (b : ℬ), φ α ∈ b.val ∧
      ∀ y : FinalSegTop κ φ, α ≤ y.idx → φ y.idx ∈ b.val → y ∈ U.val := by
    intro U
    obtain ⟨x, hxU⟩ := (h𝒮open U.val U.property).2
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (h𝒮open U.val U.property).1 x hxU
    obtain ⟨b, hbℬ, hxb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hxV)
    exact ⟨x.idx, ⟨b, hbℬ⟩, hxb, fun y hxy hyb ↦ hsub y hxy (hbV hyb)⟩
  choose α b hbmem hbsub using hpick
  have hinj : Injective b := by
    intro U₁ U₂ hEq
    by_contra hne
    have hne' : U₁.val ≠ U₂.val := fun h ↦ hne (Subtype.ext h)
    have hdisj := h𝒮disj U₁.property U₂.property hne'
    have hopen : IsOpen (b U₁).val := hℬbasis.isOpen (b U₁).property
    obtain ⟨β, hβge, hβmem⟩ := hcof (b U₁).val hopen ⟨φ (α U₁), hbmem U₁⟩ (max (α U₁) (α U₂))
    have h1 : (⟨β⟩ : FinalSegTop κ φ) ∈ U₁.val :=
      hbsub U₁ ⟨β⟩ ((le_max_left _ _).trans hβge) hβmem
    have h2 : (⟨β⟩ : FinalSegTop κ φ) ∈ U₂.val :=
      hbsub U₂ ⟨β⟩ ((le_max_right _ _).trans hβge) (hEq ▸ hβmem)
    exact Set.disjoint_left.mp hdisj h1 h2
  exact (Cardinal.mk_le_of_injective hinj).trans hℬcard

theorem weight_eq (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hχ : character Y ≤ Order.succ κ) :
    weight (FinalSegTop κ φ) = Order.succ κ := by
  refine le_antisymm ?_ ((density_eq (φ := φ) hκ).ge.trans (density_le_weight _))
  calc
    weight (FinalSegTop κ φ)
        ≤ max (card (FinalSegTop κ φ)) (character (FinalSegTop κ φ)) :=
      weight_le_max_card_character _
    _ ≤ max (Order.succ κ) (Order.succ κ) :=
      max_le_max (card_eq hκ).le (character_le.trans hχ)
    _ = Order.succ κ := max_self _

end FinalSegTop

/-! ### Part 2: `FinalSegCantor κ` (`(ℵ₀, κ⁺, κ⁺, κ, κ, κ⁺)`) -/

/-- Basic finite-cylinder index type `(F, g)` on `CantorCube κ`. -/
abbrev CantorCylIdx (κ : Cardinal.{0}) : Type :=
  Σ F : Finset κ.out, (F → Bool)

theorem mk_cantorCylIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(CantorCylIdx κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  refine le_antisymm ?_ ?_
  · calc
      #(CantorCylIdx κ) = Cardinal.sum (fun F : Finset κ.out ↦ #(F → Bool)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Finset κ.out ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ fun F ↦ (Cardinal.lt_aleph0_of_finite _).le
      _ = #(Finset κ.out) * (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ * (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
      _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)
  · have hinj : Injective (fun i : κ.out ↦
        (⟨{i}, fun _ ↦ true⟩ : CantorCylIdx κ)) := by
      intro i j h
      have hF : ({i} : Finset κ.out) = {j} := congrArg Sigma.fst h
      exact Finset.singleton_injective hF
    exact (Cardinal.mk_out κ).symm.le.trans (Cardinal.mk_le_of_injective hinj)

/-- Helper bijection `OrdIdx κ ≃ κ.out`. -/
noncomputable def ordEquivOut (κ : Cardinal.{0}) : OrdIdx κ ≃ κ.out := by
  apply Nonempty.some
  rw [← Cardinal.eq, mk_ordIdx, Cardinal.mk_out]

/-- Helper bijection `OrdIdx κ ≃ CantorCylIdx κ` for `κ ≥ ℵ₀`. -/
noncomputable def ordEquivCyl {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    OrdIdx κ ≃ CantorCylIdx κ := by
  apply Nonempty.some
  rw [← Cardinal.eq, mk_ordIdx, mk_cantorCylIdx hκ]

/-- Helper bijection `κ.out ≃ (κ.out × ℕ) ⊕ ℕ` for `κ ≥ ℵ₀`. -/
noncomputable def outSplitEquiv {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    κ.out ≃ (κ.out × ℕ) ⊕ ℕ := by
  apply Nonempty.some
  rw [← Cardinal.eq, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_out, Cardinal.mk_nat,
    Cardinal.mul_eq_max hκ le_rfl, max_eq_left hκ, Cardinal.add_eq_max hκ, max_eq_left hκ]

/-- Chosen injection `SuccOrdIdx κ ↪ CantorCube κ` (exists in pure ZFC since `κ⁺ ≤ 2 ^ κ`). -/
noncomputable def succOrdToCantorRaw {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    SuccOrdIdx κ ↪ CantorCube κ := by
  have hle : #(SuccOrdIdx κ) ≤ #(CantorCube κ) := by
    have : Infinite (CantorCube κ) := CantorCube.infinite hκ
    rw [mk_succOrdIdx, ← card_eq_mk, CantorCube.card_eq hκ]
    exact Order.succ_le_of_lt (Cardinal.cantor κ)
  exact (Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hle)).some

/-- Common ordinal-arithmetic helper: given `α : SuccOrdIdx κ` and `r : OrdIdx κ`, construct
`β ≥ α` in `SuccOrdIdx κ` with `κ.ord ≤ ordOf β` and `ordOf β % κ.ord = ordOfK r`. -/
theorem exists_cofinal_mod {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (α : SuccOrdIdx κ) (r : OrdIdx κ) :
    ∃ β : SuccOrdIdx κ, α ≤ β ∧ κ.ord ≤ ordOf β ∧ ordOf β % κ.ord = ordOfK r := by
  have hκpos : (0 : Ordinal.{0}) < κ.ord :=
    Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos hκ)
  let q : Ordinal.{0} := max 1 (ordOf α / κ.ord + 1)
  let b : Ordinal.{0} := κ.ord * q + ordOfK r
  have hqcard : q.card ≤ κ := by
    have h1 : (1 : Ordinal.{0}).card ≤ κ := by simpa using one_le_aleph0.trans hκ
    have h2 : (ordOf α / κ.ord + 1).card ≤ κ := by
      rw [Ordinal.card_add, Ordinal.card_one]
      have hdiv : (ordOf α / κ.ord).card ≤ κ := by
        have h1le : (1 : Ordinal.{0}) ≤ κ.ord := Order.one_le_iff_pos.mpr hκpos
        have hle1 : ordOf α / κ.ord ≤ ordOf α := by
          calc
            ordOf α / κ.ord = 1 * (ordOf α / κ.ord) := (one_mul _).symm
            _ ≤ κ.ord * (ordOf α / κ.ord) := mul_le_mul_left h1le _
            _ ≤ ordOf α := Ordinal.mul_div_le (ordOf α) κ.ord
        exact (Ordinal.card_le_card hle1).trans (card_ordOf_le α)
      exact (add_le_add hdiv le_rfl).trans
        ((Cardinal.add_eq_max hκ).trans (max_eq_left (one_le_aleph0.trans hκ))).le
    by_cases hle' : (1 : Ordinal.{0}) ≤ ordOf α / κ.ord + 1
    · rw [show q = ordOf α / κ.ord + 1 from max_eq_right hle']; exact h2
    · rw [show q = 1 from max_eq_left (le_of_not_ge hle')]; exact h1
  have hblt : b < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord, Order.lt_succ_iff, Ordinal.card_add, Ordinal.card_mul, Cardinal.card_ord]
    have hrcard : (ordOfK r).card ≤ κ := (Cardinal.lt_ord.mp (ordOfK_lt r)).le
    calc
      κ * q.card + (ordOfK r).card ≤ κ * κ + κ := add_le_add (mul_le_mul' le_rfl hqcard) hrcard
      _ = κ := by rw [Cardinal.mul_eq_self hκ, Cardinal.add_eq_max hκ, max_self]
  let β : SuccOrdIdx κ := ofOrd b hblt
  refine ⟨β, ?_, ?_, ?_⟩
  · rw [← ordOf_le_iff, ordOf_ofOrd]
    have hlt1 : ordOf α < κ.ord * (ordOf α / κ.ord + 1) := by
      rw [mul_add, mul_one]
      calc
        ordOf α = κ.ord * (ordOf α / κ.ord) + ordOf α % κ.ord := (Ordinal.div_add_mod _ _).symm
        _ < κ.ord * (ordOf α / κ.ord) + κ.ord :=
          add_lt_add_right (Ordinal.mod_lt (ordOf α) hκpos.ne') _
    exact hlt1.le.trans ((mul_le_mul_right (le_max_right _ _) _).trans le_self_add)
  · rw [ordOf_ofOrd]
    exact ((mul_one _).symm.trans_le (mul_le_mul_right (le_max_left _ _) _)).trans le_self_add
  · rw [ordOf_ofOrd, Ordinal.mul_add_mod_self, Ordinal.mod_eq_of_lt (ordOfK_lt r)]

/-- Injective, cofinally dense map `SuccOrdIdx κ → CantorCube κ` placing single-coordinate
indicators on `< κ.ord` and infinitely-redundant cylinder-matching points on `≥ κ.ord`. -/
noncomputable def finalSegCantorMap {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    SuccOrdIdx κ → CantorCube κ := fun α j ↦
  if h : ordOf α < κ.ord then
    @decide (j = ordEquivOut κ (ofOrdK (ordOf α) h)) (Classical.propDecidable _)
  else
    let r : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let cyl := ordEquivCyl hκ r
    let enc : CantorCube κ := fun j ↦
      match outSplitEquiv hκ j with
      | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
      | Sum.inr _ => true
    @dite _ (j ∈ cyl.1) (Classical.propDecidable _) (fun hj ↦ cyl.2 ⟨j, hj⟩) (fun _ ↦ enc j)

theorem finalSegCantorMap_of_lt {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {α : SuccOrdIdx κ} (h : ordOf α < κ.ord) (j : κ.out) :
    finalSegCantorMap hκ α j =
      @decide (j = ordEquivOut κ (ofOrdK (ordOf α) h)) (Classical.propDecidable _) := by
  unfold finalSegCantorMap
  split_ifs
  rfl

theorem finalSegCantorMap_of_ge {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    {α : SuccOrdIdx κ} (h : ¬ ordOf α < κ.ord) (j : κ.out) :
    finalSegCantorMap hκ α j =
      let r : OrdIdx κ :=
        ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
          (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
      let cyl := ordEquivCyl hκ r
      @dite _ (j ∈ cyl.1) (Classical.propDecidable _) (fun hj ↦ cyl.2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
          | Sum.inr _ => true) := by
  unfold finalSegCantorMap
  split_ifs
  rfl

theorem finalSegCantorMap_injective {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Injective (finalSegCantorMap hκ) := by
  intro α β hEq
  by_cases hα : ordOf α < κ.ord <;> by_cases hβ : ordOf β < κ.ord
  · have h1 := congrFun hEq (ordEquivOut κ (ofOrdK (ordOf α) hα))
    rw [finalSegCantorMap_of_lt hκ hα, finalSegCantorMap_of_lt hκ hβ] at h1
    have htrue : @decide (ordEquivOut κ (ofOrdK (ordOf α) hα) =
        ordEquivOut κ (ofOrdK (ordOf α) hα)) (Classical.propDecidable _) = true :=
      @decide_eq_true _ (Classical.propDecidable _) rfl
    have h2 := @of_decide_eq_true _ (Classical.propDecidable _) (h1.symm.trans htrue)
    have h3 : ofOrdK (ordOf α) hα = ofOrdK (ordOf β) hβ := (ordEquivOut κ).injective h2
    exact ordOf_injective (by have := congrArg ordOfK h3; simpa using this)
  · exfalso
    let rβ : OrdIdx κ :=
      ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let Fβ := (ordEquivCyl hκ rβ).1
    let bad : Set ℕ := {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) ∈ Fβ ∨
      (outSplitEquiv hκ).symm (Sum.inr n) = ordEquivOut κ (ofOrdK (ordOf α) hα)}
    have hbad_fin : bad.Finite := by
      have h1 : {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) ∈ Fβ}.Finite :=
        Fβ.finite_toSet.preimage fun _ _ _ _ h ↦ Sum.inr.inj ((outSplitEquiv hκ).symm.injective h)
      have h2 : {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) =
          ordEquivOut κ (ofOrdK (ordOf α) hα)}.Finite :=
        (finite_singleton _).preimage fun _ _ _ _ h ↦
          Sum.inr.inj ((outSplitEquiv hκ).symm.injective h)
      exact h1.union h2
    obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hbad_fin).nonempty
    let j := (outSplitEquiv hκ).symm (Sum.inr n)
    have hjF : j ∉ Fβ := fun h ↦ hn.2 (Or.inl h)
    have hjne : j ≠ ordEquivOut κ (ofOrdK (ordOf α) hα) := fun h ↦ hn.2 (Or.inr h)
    have hval := congrFun hEq j
    rw [finalSegCantorMap_of_lt hκ hα, finalSegCantorMap_of_ge hκ hβ] at hval
    have hL : @decide (j = ordEquivOut κ (ofOrdK (ordOf α) hα))
        (Classical.propDecidable _) = false := by
      classical
      simp [hjne]
    have hR : @dite _ (j ∈ Fβ) (Classical.propDecidable _)
        (fun hj ↦ (ordEquivCyl hκ rβ).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ β i
          | Sum.inr _ => true) = true := by
      split_ifs
      simp [j]
    change @decide (j = ordEquivOut κ (ofOrdK (ordOf α) hα)) (Classical.propDecidable _) =
        @dite _ (j ∈ Fβ) (Classical.propDecidable _) (fun hj ↦ (ordEquivCyl hκ rβ).2 ⟨j, hj⟩)
          (fun _ ↦ match outSplitEquiv hκ j with
            | Sum.inl (i, _) => succOrdToCantorRaw hκ β i
            | Sum.inr _ => true) at hval
    rw [hL, hR] at hval; cases hval
  · exfalso
    let rα : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let Fα := (ordEquivCyl hκ rα).1
    let bad : Set ℕ := {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) ∈ Fα ∨
      (outSplitEquiv hκ).symm (Sum.inr n) = ordEquivOut κ (ofOrdK (ordOf β) hβ)}
    have hbad_fin : bad.Finite := by
      have h1 : {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) ∈ Fα}.Finite :=
        Fα.finite_toSet.preimage fun _ _ _ _ h ↦ Sum.inr.inj ((outSplitEquiv hκ).symm.injective h)
      have h2 : {n : ℕ | (outSplitEquiv hκ).symm (Sum.inr n) =
          ordEquivOut κ (ofOrdK (ordOf β) hβ)}.Finite :=
        (finite_singleton _).preimage fun _ _ _ _ h ↦
          Sum.inr.inj ((outSplitEquiv hκ).symm.injective h)
      exact h1.union h2
    obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hbad_fin).nonempty
    let j := (outSplitEquiv hκ).symm (Sum.inr n)
    have hjF : j ∉ Fα := fun h ↦ hn.2 (Or.inl h)
    have hjne : j ≠ ordEquivOut κ (ofOrdK (ordOf β) hβ) := fun h ↦ hn.2 (Or.inr h)
    have hval := congrFun hEq j
    rw [finalSegCantorMap_of_ge hκ hα, finalSegCantorMap_of_lt hκ hβ] at hval
    have hR : @decide (j = ordEquivOut κ (ofOrdK (ordOf β) hβ))
        (Classical.propDecidable _) = false := by
      classical
      simp [hjne]
    have hL : @dite _ (j ∈ Fα) (Classical.propDecidable _)
        (fun hj ↦ (ordEquivCyl hκ rα).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
          | Sum.inr _ => true) = true := by
      split_ifs
      simp [j]
    change @dite _ (j ∈ Fα) (Classical.propDecidable _) (fun hj ↦ (ordEquivCyl hκ rα).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
          | Sum.inr _ => true) =
        @decide (j = ordEquivOut κ (ofOrdK (ordOf β) hβ)) (Classical.propDecidable _) at hval
    rw [hL, hR] at hval; cases hval
  · by_contra hne
    have hraw : succOrdToCantorRaw hκ α ≠ succOrdToCantorRaw hκ β :=
      fun h ↦ hne ((succOrdToCantorRaw hκ).injective h)
    have hex : ∃ i : κ.out, succOrdToCantorRaw hκ α i ≠ succOrdToCantorRaw hκ β i := by
      by_contra hall; push Not at hall; exact hraw (funext hall)
    obtain ⟨i, hi⟩ := hex
    let rα : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let rβ : OrdIdx κ :=
      ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let Fα := (ordEquivCyl hκ rα).1
    let Fβ := (ordEquivCyl hκ rβ).1
    let bad : Set ℕ := {n : ℕ | (outSplitEquiv hκ).symm (Sum.inl (i, n)) ∈ Fα ∨
      (outSplitEquiv hκ).symm (Sum.inl (i, n)) ∈ Fβ}
    have hbad_fin : bad.Finite := by
      have hinj_n : Injective (fun n : ℕ ↦ (outSplitEquiv hκ).symm (Sum.inl (i, n))) :=
        fun _ _ h ↦ congrArg Prod.snd (Sum.inl.inj ((outSplitEquiv hκ).symm.injective h))
      exact (Fα.finite_toSet.preimage fun _ _ _ _ h ↦ hinj_n h).union
        (Fβ.finite_toSet.preimage fun _ _ _ _ h ↦ hinj_n h)
    obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hbad_fin).nonempty
    let j := (outSplitEquiv hκ).symm (Sum.inl (i, n))
    have hjα : j ∉ Fα := fun h ↦ hn.2 (Or.inl h)
    have hjβ : j ∉ Fβ := fun h ↦ hn.2 (Or.inr h)
    have hval := congrFun hEq j
    rw [finalSegCantorMap_of_ge hκ hα, finalSegCantorMap_of_ge hκ hβ] at hval
    change @dite _ (j ∈ Fα) (Classical.propDecidable _) (fun hj ↦ (ordEquivCyl hκ rα).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
          | Sum.inr _ => true) =
      @dite _ (j ∈ Fβ) (Classical.propDecidable _) (fun hj ↦ (ordEquivCyl hκ rβ).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ β i
          | Sum.inr _ => true) at hval
    split_ifs at hval
    simp only [j, Equiv.apply_symm_apply] at hval
    exact hi hval

theorem finalSegCantorMap_cofinal {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    ∀ V : Set (CantorCube κ), IsOpen V → V.Nonempty →
      ∀ α : SuccOrdIdx κ, ∃ β ≥ α, finalSegCantorMap hκ β ∈ V := by
  intro V hV ⟨f₀, hf₀⟩ α
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV f₀ hf₀
  let cyl : CantorCylIdx κ := ⟨F, fun i ↦ f₀ i.val⟩
  let r : OrdIdx κ := (ordEquivCyl hκ).symm cyl
  obtain ⟨β, hαle, hκle, hmod⟩ := exists_cofinal_mod hκ α r
  refine ⟨β, hαle, hFsub fun i hi ↦ ?_⟩
  have hnotlt : ¬ ordOf β < κ.ord := not_lt.mpr hκle
  have hκpos : (0 : Ordinal.{0}) < κ.ord :=
    Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos hκ)
  have hrEq : ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) hκpos.ne') = r :=
    ordOfK_injective (by simp [hmod])
  have hcylEq : ordEquivCyl hκ (ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) hκpos.ne')) =
      cyl := by
    rw [hrEq]; exact (ordEquivCyl hκ).apply_symm_apply cyl
  have hval : finalSegCantorMap hκ β i = f₀ i := by
    rw [finalSegCantorMap_of_ge hκ hnotlt]
    dsimp only
    rw [hcylEq]
    split_ifs with hmem
    · rfl
    · exact absurd hi hmem
  rw [hval]
  exact (ht i hi).2

/-- `FinalSegCantor κ` (`ℵ₀ ≤ κ`): realizes `(ℵ₀, Order.succ κ, Order.succ κ, κ, κ, Order.succ κ)`
in pure ZFC. -/
abbrev FinalSegCantor (κ : Cardinal.{0}) (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : Type :=
  FinalSegTop κ (finalSegCantorMap hκ)

namespace FinalSegCantor

theorem t2Space {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    T2Space (FinalSegCantor κ hκ) :=
  FinalSegTop.t2Space_of_injective (finalSegCantorMap_injective hκ)

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (FinalSegCantor κ hκ) = (ℵ₀ : Cardinal.{0}) := by
  rw [cellularity_eq_aleph0_iff]
  intro S hopen hdisj
  by_contra hSunc
  have hcyl : ∀ u : S, ∃ (α : SuccOrdIdx κ) (F : Finset κ.out) (g : κ.out → Bool),
      ∀ y : FinalSegCantor κ hκ, α ≤ y.idx →
        (∀ i ∈ F, finalSegCantorMap hκ y.idx i = g i) → y ∈ u.val := by
    intro u
    obtain ⟨x, hxU⟩ := (hopen u.val u.property).2
    obtain ⟨V, hV, hxV, hsub⟩ := FinalSegTop.isOpen_iff.mp (hopen u.val u.property).1 x hxU
    obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV (finalSegCantorMap hκ x.idx) hxV
    refine ⟨x.idx, F, finalSegCantorMap hκ x.idx, fun y hxy hy ↦ hsub y hxy ?_⟩
    exact hFsub fun i hi ↦ (hy i hi).symm ▸ (ht i hi).2
  choose α F g hFg using hcyl
  have hFfin_fib : ∀ F₀ : Finset κ.out, {u : S | F u = F₀}.Countable := by
    intro F₀
    let restrict : {u : S | F u = F₀} → (F₀ → Bool) := fun u i ↦ g u.val i.val
    have hinj : Injective restrict := by
      intro u₁ u₂ h
      by_contra hne
      have hne' : u₁.val.val ≠ u₂.val.val := fun heq ↦ hne (Subtype.ext (Subtype.ext heq))
      have hd := hdisj u₁.val.property u₂.val.property hne'
      let V : Set (CantorCube κ) := {f : CantorCube κ | ∀ i ∈ F₀, f i = g u₁.val i}
      have hVopen : IsOpen V := by
        have hEq : V = ⋂ i ∈ F₀, (fun f : CantorCube κ ↦ f i) ⁻¹' {g u₁.val i} := by
          ext f; simp [V]
        rw [hEq]
        exact isOpen_biInter_finset fun i _ ↦
          IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
            (isOpen_discrete _)
      obtain ⟨β, hβge, hβV⟩ := finalSegCantorMap_cofinal hκ V hVopen ⟨g u₁.val, fun _ _ ↦ rfl⟩
        (max (α u₁.val) (α u₂.val))
      have h1 : (⟨β⟩ : FinalSegCantor κ hκ) ∈ u₁.val.val :=
        hFg u₁.val ⟨β⟩ ((le_max_left _ _).trans hβge) fun i hi ↦
          hβV i (u₁.property ▸ hi)
      have h2 : (⟨β⟩ : FinalSegCantor κ hκ) ∈ u₂.val.val :=
        hFg u₂.val ⟨β⟩ ((le_max_right _ _).trans hβge) fun i hi ↦ by
          have hi' : i ∈ F₀ := u₂.property ▸ hi
          exact (hβV i hi').trans (congrFun h ⟨i, hi'⟩)
      exact Set.disjoint_left.mp hd h1 h2
    have : Finite (F₀ → Bool) := inferInstance
    have : Finite {u : S | F u = F₀} := Finite.of_injective restrict hinj
    exact Set.to_countable _
  have hrange_unc : ¬ (range F).Countable := by
    intro hcnt
    have hcov : (Set.univ : Set S) ⊆ ⋃ F₀ ∈ range F, {u : S | F u = F₀} :=
      fun u _ ↦ mem_biUnion ⟨u, rfl⟩ rfl
    have huniv_cnt : (Set.univ : Set S).Countable :=
      (hcnt.biUnion fun F₀ _ ↦ hFfin_fib F₀).mono hcov
    have hScnt : S.Countable := by
      rw [Set.countable_univ_iff] at huniv_cnt
      exact Set.countable_coe_iff.mp huniv_cnt
    exact hSunc hScnt
  classical
  obtain ⟨R, T, hTsub, hTunc, hTdelta⟩ := exists_uncountable_delta_system hrange_unc
  choose u hu using fun t : T ↦ hTsub t.property
  let resR : T → (R → Bool) := fun t i ↦ g (u t) i.val
  have hnot_inj : ¬ Injective resR := by
    intro hinj
    have : Finite (R → Bool) := inferInstance
    have : Finite T := Finite.of_injective resR hinj
    exact hTunc (Set.to_countable T)
  rw [Injective] at hnot_inj
  push Not at hnot_inj
  obtain ⟨t₁, t₂, heqR, hneT⟩ := hnot_inj
  have hneF : t₁.val ≠ t₂.val := fun h ↦ hneT (Subtype.ext h)
  have hneU : (u t₁).val ≠ (u t₂).val := fun h ↦
    hneF (by rw [← hu t₁, ← hu t₂, Subtype.ext h])
  have hdelta := hTdelta t₁.val t₁.property t₂.val t₂.property hneF
  let f : CantorCube κ := fun i ↦ if i ∈ t₁.val then g (u t₁) i else g (u t₂) i
  let V : Set (CantorCube κ) := {h : CantorCube κ | ∀ i ∈ t₁.val ∪ t₂.val, h i = f i}
  have hVopen : IsOpen V := by
    have hEq : V = ⋂ i ∈ (t₁.val ∪ t₂.val), (fun h : CantorCube κ ↦ h i) ⁻¹' {f i} := by
      ext h; simp [V]
    rw [hEq]
    exact isOpen_biInter_finset fun i _ ↦
      IsOpen.preimage (continuous_apply i : Continuous fun h : CantorCube κ ↦ h i)
        (isOpen_discrete _)
  obtain ⟨β, hβge, hβV⟩ := finalSegCantorMap_cofinal hκ V hVopen ⟨f, fun _ _ ↦ rfl⟩
    (max (α (u t₁)) (α (u t₂)))
  have h1 : (⟨β⟩ : FinalSegCantor κ hκ) ∈ (u t₁).val :=
    hFg (u t₁) ⟨β⟩ ((le_max_left _ _).trans hβge) fun i hi ↦ by
      have hi' : i ∈ t₁.val := hu t₁ ▸ hi
      have hEq := hβV i (Finset.mem_union_left _ hi')
      simpa [f, hi'] using hEq
  have h2 : (⟨β⟩ : FinalSegCantor κ hκ) ∈ (u t₂).val :=
    hFg (u t₂) ⟨β⟩ ((le_max_right _ _).trans hβge) fun i hi ↦ by
      have hi' : i ∈ t₂.val := hu t₂ ▸ hi
      have hEq := hβV i (Finset.mem_union_right _ hi')
      by_cases hi1 : i ∈ t₁.val
      · have hiR : i ∈ R := by rw [← hdelta]; exact Finset.mem_inter.mpr ⟨hi1, hi'⟩
        have hR := congrFun heqR ⟨i, hiR⟩
        simpa [f, hi1, resR, hR] using hEq
      · simpa [f, hi1] using hEq
  exact Set.disjoint_left.mp (hdisj (u t₁).property (u t₂).property hneU) h1 h2

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (FinalSegCantor κ hκ) = κ := by
  refine le_antisymm
    (FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_le hκ)) ?_
  have hκlt : κ.ord < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord, Cardinal.card_ord]; exact Order.lt_succ κ
  let tail : Set (FinalSegCantor κ hκ) := {y | ofOrd κ.ord hκlt ≤ y.idx}
  let slice : OrdIdx κ → Set (FinalSegCantor κ hκ) := fun α ↦
    {y | ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt) ≤ y.idx ∧
      finalSegCantorMap hκ y.idx (ordEquivOut κ α) = true}
  let 𝒰 : Set (Set (FinalSegCantor κ hκ)) := insert tail (range slice)
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨α, rfl⟩)
    · exact FinalSegTop.isOpen_tail (ofOrd κ.ord hκlt)
    · exact FinalSegTop.isOpen_tail_inter (ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt))
        (IsOpen.preimage (continuous_apply (ordEquivOut κ α) :
            Continuous fun f : CantorCube κ ↦ f (ordEquivOut κ α))
          (isOpen_discrete ({true} : Set Bool)))
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext y; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hy : ordOf y.idx < κ.ord
    · let α : OrdIdx κ := ofOrdK (ordOf y.idx) hy
      refine ⟨slice α, Or.inr ⟨α, rfl⟩, ?_, ?_⟩
      · rw [← ordOf_le_iff, ordOf_ofOrd]; simp [α]
      · rw [finalSegCantorMap_of_lt hκ hy]; simp [α]
    · refine ⟨tail, mem_insert _ _, ?_⟩
      change ofOrd κ.ord hκlt ≤ y.idx
      rw [← ordOf_le_iff, ordOf_ofOrd]; exact not_lt.mp hy
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
  have hslice_in : ∀ α : OrdIdx κ, slice α ∈ 𝒱 := by
    intro α
    let yα : FinalSegCantor κ hκ := ⟨ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt)⟩
    rcases mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ yα) with ⟨V, hV𝒱, hyV⟩
    rcases h𝒱sub hV𝒱 with rfl | ⟨β, rfl⟩
    · have hle : κ.ord ≤ ordOfK α := by
        have h := ordOf_le_iff.mpr hyV
        simpa [yα] using h
      exact absurd (ordOfK_lt α) (not_lt.mpr hle)
    · have hval : finalSegCantorMap hκ yα.idx (ordEquivOut κ β) = true := hyV.2
      have hlt : ordOf yα.idx < κ.ord := by simpa [yα] using ordOfK_lt α
      rw [finalSegCantorMap_of_lt hκ hlt] at hval
      have hEq := (ordEquivOut κ).injective (@of_decide_eq_true _ (Classical.propDecidable _) hval)
      have hβα : β = α := ordOfK_injective (by
        have := congrArg ordOfK hEq
        simpa [yα] using this)
      exact hβα ▸ hV𝒱
  have hinj : Injective (fun α : OrdIdx κ ↦ (⟨slice α, hslice_in α⟩ : 𝒱)) := by
    intro α₁ α₂ h
    have hEq : slice α₁ = slice α₂ := congrArg Subtype.val h
    let y₁ : FinalSegCantor κ hκ := ⟨ofOrd (ordOfK α₁) ((ordOfK_lt α₁).trans hκlt)⟩
    have hlt₁ : ordOf y₁.idx < κ.ord := by simpa [y₁] using ordOfK_lt α₁
    have hy₁ : y₁ ∈ slice α₂ := by
      rw [← hEq]
      refine ⟨le_rfl, ?_⟩
      have hof : ofOrdK (ordOf y₁.idx) hlt₁ = α₁ := ordOfK_injective (by simp [y₁])
      rw [finalSegCantorMap_of_lt hκ hlt₁, hof]; simp
    have hval := hy₁.2
    rw [finalSegCantorMap_of_lt hκ hlt₁] at hval
    have hEq' := (ordEquivOut κ).injective (@of_decide_eq_true _ (Classical.propDecidable _) hval)
    exact ordOfK_injective (by have := congrArg ordOfK hEq'; simpa [y₁] using this.symm)
  exact (mk_ordIdx κ).symm.le.trans ((Cardinal.mk_le_of_injective hinj).trans h𝒱card)

theorem character_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (FinalSegCantor κ hκ) = κ := by
  refine le_antisymm (FinalSegTop.character_le.trans (CantorCube.character_eq hκ).le) ?_
  have h0lt : (0 : Ordinal.{0}) < (Order.succ κ).ord :=
    Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos (hκ.trans (Order.le_succ κ)))
  let x₀ : FinalSegCantor κ hκ := ⟨ofOrd 0 h0lt⟩
  obtain ⟨𝒩, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x₀
  have hcyl : ∀ u : 𝒩, ∃ F : Finset κ.out, ∀ y : FinalSegCantor κ hκ,
      (∀ i ∈ F, finalSegCantorMap hκ y.idx i = finalSegCantorMap hκ x₀.idx i) → y ∈ u.val := by
    intro u
    obtain ⟨V, hV, hxV, hsub⟩ :=
      FinalSegTop.isOpen_iff.mp (hopen u.val u.property).1 x₀ (hopen u.val u.property).2
    obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV (finalSegCantorMap hκ x₀.idx) hxV
    refine ⟨F, fun y hy ↦ hsub y ?_ (hFsub fun i hi ↦ ?_)⟩
    · rw [← ordOf_le_iff]; simp [x₀]
    · rw [hy i hi]; exact (ht i hi).2
  choose F hF using hcyl
  have hcov : (Set.univ : Set κ.out) ⊆ ⋃ u : 𝒩, (F u : Set κ.out) := by
    intro i _
    let W : Set (FinalSegCantor κ hκ) :=
      {y | finalSegCantorMap hκ y.idx i = finalSegCantorMap hκ x₀.idx i}
    have hWopen : IsOpen W :=
      IsOpen.preimage (FinalSegTop.continuous_map (φ := finalSegCantorMap hκ))
        (IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
          (isOpen_discrete ({finalSegCantorMap hκ x₀.idx i} : Set Bool)))
    obtain ⟨u, hu𝒩, huW⟩ := hbase W hWopen rfl
    refine mem_iUnion.mpr ⟨⟨u, hu𝒩⟩, ?_⟩
    by_contra hiF
    classical
    let f₁ : CantorCube κ :=
      Function.update (finalSegCantorMap hκ x₀.idx) i (!finalSegCantorMap hκ x₀.idx i)
    let cyl : Set (CantorCube κ) :=
      {f | (∀ j ∈ F ⟨u, hu𝒩⟩, f j = finalSegCantorMap hκ x₀.idx j) ∧
        f i = !finalSegCantorMap hκ x₀.idx i}
    have hcyl_open : IsOpen cyl := by
      have hEq : cyl = (⋂ j ∈ F ⟨u, hu𝒩⟩, (fun f : CantorCube κ ↦ f j) ⁻¹'
            {finalSegCantorMap hκ x₀.idx j}) ∩
          (fun f : CantorCube κ ↦ f i) ⁻¹' {!finalSegCantorMap hκ x₀.idx i} := by
        ext f; simp [cyl]
      rw [hEq]
      exact (isOpen_biInter_finset fun j _ ↦
        IsOpen.preimage (continuous_apply j : Continuous fun f : CantorCube κ ↦ f j)
          (isOpen_discrete _)).inter
        (IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
          (isOpen_discrete _))
    have hcyl_ne : cyl.Nonempty := ⟨f₁,
      fun j hj ↦ Function.update_of_ne (fun hji : j = i ↦ hiF (hji ▸ hj)) _ _,
      Function.update_self _ _ _⟩
    obtain ⟨β, _, hβcyl⟩ := finalSegCantorMap_cofinal hκ cyl hcyl_open hcyl_ne x₀.idx
    have hβu : (⟨β⟩ : FinalSegCantor κ hκ) ∈ u := hF ⟨u, hu𝒩⟩ ⟨β⟩ hβcyl.1
    have hbad : finalSegCantorMap hκ β i = finalSegCantorMap hκ x₀.idx i := huW hβu
    rw [hβcyl.2] at hbad
    cases h : finalSegCantorMap hκ x₀.idx i <;> rw [h] at hbad <;> cases hbad
  have hle : κ ≤ #𝒩 * (ℵ₀ : Cardinal.{0}) := by
    calc
      κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
      _ ≤ #(⋃ u : 𝒩, (F u : Set κ.out)) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ Cardinal.sum (fun u : 𝒩 ↦ #(F u : Set κ.out)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : 𝒩 ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ fun u ↦ (Cardinal.lt_aleph0_of_finite _).le
      _ = #𝒩 * (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    κ ≤ #𝒩 * (ℵ₀ : Cardinal.{0}) := hle
    _ ≤ character (FinalSegCantor κ hκ) * (ℵ₀ : Cardinal.{0}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character x₀) le_rfl
    _ = character (FinalSegCantor κ hκ) :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

end FinalSegCantor

/-- Exact Classic Six vector of `FinalSegCantor κ`:
`(ℵ₀, Order.succ κ, Order.succ κ, κ, κ, Order.succ κ)` in pure ZFC for every `κ ≥ ℵ₀`. -/
theorem classicSixVec_finalSegCantor {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (FinalSegCantor κ hκ) =
      ![(ℵ₀ : Cardinal.{0}), Order.succ κ, Order.succ κ, κ, κ, Order.succ κ] := by
  ext i; fin_cases i
  · exact FinalSegCantor.cellularity_eq hκ
  · exact FinalSegTop.density_eq hκ
  · exact FinalSegTop.weight_eq hκ ((CantorCube.character_eq hκ).le.trans (Order.le_succ κ))
  · exact FinalSegCantor.lindelofDegree_eq hκ
  · exact FinalSegCantor.character_eq hκ
  · exact FinalSegTop.card_eq hκ

/-! ### Part 3: `FinalSegBaire κ` (`(κ, κ⁺, κ⁺, κ, ℵ₀, κ⁺)`) -/

/-- Basic finite-prefix cylinder index type `(n, s)` on `BaireSpace κ`. -/
abbrev BaireCylIdx (κ : Cardinal.{0}) : Type :=
  Σ n : ℕ, (Fin n → κ.out)

theorem mk_baireCylIdx {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(BaireCylIdx κ) = κ := by
  refine le_antisymm ?_ ?_
  · calc
      #(BaireCylIdx κ) = Cardinal.sum (fun n : ℕ ↦ #(Fin n → κ.out)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := by
        refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
        rw [Cardinal.mk_arrow, Cardinal.mk_out, Cardinal.mk_fintype, Fintype.card_fin,
          Cardinal.lift_id, Cardinal.lift_id]
        induction n with
        | zero => simp [one_le_aleph0.trans hκ]
        | succ m ih =>
          rw [Nat.cast_add, Nat.cast_one, Cardinal.power_add, Cardinal.power_one]
          exact (mul_le_mul' ih le_rfl).trans (Cardinal.mul_eq_self hκ).le
      _ = #ℕ * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ := by
        rw [Cardinal.mk_nat, Cardinal.mul_eq_max le_rfl hκ, max_eq_right hκ]
  · have hinj : Injective (fun a : κ.out ↦ (⟨1, fun _ ↦ a⟩ : BaireCylIdx κ)) := by
      intro a b h
      have h2 := eq_of_heq (Sigma.ext_iff.mp h).2
      exact congrFun h2 0
    exact (Cardinal.mk_out κ).symm.le.trans (Cardinal.mk_le_of_injective hinj)

/-- Helper bijection `OrdIdx κ ≃ BaireCylIdx κ` for `κ ≥ ℵ₀`. -/
noncomputable def ordEquivBaireCyl {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    OrdIdx κ ≃ BaireCylIdx κ := by
  apply Nonempty.some
  rw [← Cardinal.eq, mk_ordIdx, mk_baireCylIdx hκ]

/-- Chosen injection `SuccOrdIdx κ ↪ BaireSpace κ` whenever `Order.succ κ ≤ κ ^ ℵ₀`. -/
noncomputable def succOrdToBaireRaw {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    SuccOrdIdx κ ↪ BaireSpace κ := by
  have hmk : #(SuccOrdIdx κ) ≤ #(BaireSpace κ) := by
    have : Infinite (BaireSpace κ) := BaireSpace.infinite hκ
    rw [mk_succOrdIdx, ← card_eq_mk, BaireSpace.card_eq hκ]
    exact hle
  exact (Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hmk)).some

/-- Two distinct elements of `κ.out` when `κ ≥ ℵ₀`. -/
noncomputable def twoDistinctOut {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    {p : κ.out × κ.out // p.1 ≠ p.2} := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Nontrivial κ.out := inferInstance
  have hex : ∃ p : κ.out × κ.out, p.1 ≠ p.2 := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne κ.out
    exact ⟨(a, b), hab⟩
  exact ⟨hex.choose, hex.choose_spec⟩

/-- Injective, cofinally dense map `SuccOrdIdx κ → BaireSpace κ`:
- For `ordOf α < κ.ord`, sends `α` to the constant sequence `fun _ ↦ ordEquivOut κ α`.
- For `ordOf α ≥ κ.ord`, matches the prefix cylinder `ordEquivBaireCyl hκ (ordOf α % κ.ord)` and
  encodes `α` infinitely often in the tail with alternating `p.1`, `p.2` so it is never constant. -/
noncomputable def finalSegBaireMap {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    SuccOrdIdx κ → BaireSpace κ := fun α ↦
  if h : ordOf α < κ.ord then
    ⟨fun _ ↦ ordEquivOut κ (ofOrdK (ordOf α) h)⟩
  else
    let r : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let cyl := ordEquivBaireCyl hκ r
    let p := twoDistinctOut hκ
    let enc : ℕ → κ.out := fun m ↦
      match m % 3 with
      | 0 => p.val.1
      | 1 => p.val.2
      | _ => (succOrdToBaireRaw hκ hle α).toSeq (Nat.unpair (m / 3)).1
    ⟨fun m ↦ if hm : m < cyl.1 then cyl.2 ⟨m, hm⟩ else enc m⟩

theorem finalSegBaireMap_injective {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    Injective (finalSegBaireMap hκ hle) := by
  intro α β hEq
  by_cases hα : ordOf α < κ.ord <;> by_cases hβ : ordOf β < κ.ord
  · have h0 := congrFun (congrArg BaireSpace.toSeq hEq) 0
    simp only [finalSegBaireMap, dite_eq_left hα, dite_eq_left hβ] at h0
    have h1 : ofOrdK (ordOf α) hα = ofOrdK (ordOf β) hβ := (ordEquivOut κ).injective h0
    exact ordOf_injective (by have := congrArg ordOfK h1; simpa using this)
  · exfalso
    let rβ : OrdIdx κ :=
      ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let nβ := (ordEquivBaireCyl hκ rβ).1
    have h1 := congrFun (congrArg BaireSpace.toSeq hEq) (3 * nβ)
    have h2 := congrFun (congrArg BaireSpace.toSeq hEq) (3 * nβ + 1)
    simp only [finalSegBaireMap, dite_eq_left hα, dite_eq_right hβ] at h1 h2
    have hlt1 : ¬ 3 * nβ < nβ := by omega
    have hlt2 : ¬ 3 * nβ + 1 < nβ := by omega
    rw [dite_eq_right hlt1] at h1
    rw [dite_eq_right hlt2] at h2
    have hm1 : 3 * nβ % 3 = 0 := by omega
    have hm2 : (3 * nβ + 1) % 3 = 1 := by omega
    rw [hm1] at h1; rw [hm2] at h2
    exact (twoDistinctOut hκ).property (h1.symm.trans h2)
  · exfalso
    let rα : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let nα := (ordEquivBaireCyl hκ rα).1
    have h1 := congrFun (congrArg BaireSpace.toSeq hEq) (3 * nα)
    have h2 := congrFun (congrArg BaireSpace.toSeq hEq) (3 * nα + 1)
    simp only [finalSegBaireMap, dite_eq_right hα, dite_eq_left hβ] at h1 h2
    have hlt1 : ¬ 3 * nα < nα := by omega
    have hlt2 : ¬ 3 * nα + 1 < nα := by omega
    rw [dite_eq_right hlt1] at h1
    rw [dite_eq_right hlt2] at h2
    have hm1 : 3 * nα % 3 = 0 := by omega
    have hm2 : (3 * nα + 1) % 3 = 1 := by omega
    rw [hm1] at h1; rw [hm2] at h2
    exact (twoDistinctOut hκ).property (h1.trans h2.symm)
  · by_contra hne
    have hraw : succOrdToBaireRaw hκ hle α ≠ succOrdToBaireRaw hκ hle β :=
      fun h ↦ hne ((succOrdToBaireRaw hκ hle).injective h)
    have hex : ∃ k : ℕ, (succOrdToBaireRaw hκ hle α).toSeq k ≠
        (succOrdToBaireRaw hκ hle β).toSeq k := by
      by_contra hall; push Not at hall
      exact hraw (BaireSpace.toSeq_injective (funext hall))
    obtain ⟨k, hk⟩ := hex
    let rα : OrdIdx κ :=
      ofOrdK (ordOf α % κ.ord) (Ordinal.mod_lt (ordOf α) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let rβ : OrdIdx κ :=
      ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) (Cardinal.ord_pos.mpr
        (lt_of_lt_of_le Cardinal.aleph0_pos hκ)).ne')
    let nα := (ordEquivBaireCyl hκ rα).1
    let nβ := (ordEquivBaireCyl hκ rβ).1
    let t := Nat.pair k (max nα nβ)
    let m := 3 * t + 2
    have hmge : max nα nβ ≤ t := Nat.right_le_pair k (max nα nβ)
    have hmα : ¬ m < nα := by omega
    have hmβ : ¬ m < nβ := by omega
    have hval := congrFun (congrArg BaireSpace.toSeq hEq) m
    simp only [finalSegBaireMap, dite_eq_right hα, dite_eq_right hβ] at hval
    rw [dite_eq_right hmα, dite_eq_right hmβ] at hval
    have hmod : m % 3 = 2 := by omega
    have hdiv : m / 3 = t := by omega
    rw [hmod, hdiv] at hval
    simp only [t, Nat.unpair_pair] at hval
    exact hk hval

theorem finalSegBaireMap_cofinal {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    ∀ V : Set (BaireSpace κ), IsOpen V → V.Nonempty →
      ∀ α : SuccOrdIdx κ, ∃ β ≥ α, finalSegBaireMap hκ hle β ∈ V := by
  intro V hV ⟨f₀, hf₀⟩ α
  obtain ⟨n, hn⟩ := BaireSpace.isOpen_iff.mp hV f₀ hf₀
  let cyl : BaireCylIdx κ := ⟨n, fun i ↦ f₀.toSeq i.val⟩
  let r : OrdIdx κ := (ordEquivBaireCyl hκ).symm cyl
  obtain ⟨β, hαle, hκle, hmod⟩ := exists_cofinal_mod hκ α r
  refine ⟨β, hαle, hn fun i hi ↦ ?_⟩
  have hnotlt : ¬ ordOf β < κ.ord := not_lt.mpr hκle
  have hκpos : (0 : Ordinal.{0}) < κ.ord :=
    Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos hκ)
  have hrEq : ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) hκpos.ne') = r :=
    ordOfK_injective (by simp [hmod])
  have hcylEq :
      ordEquivBaireCyl hκ (ofOrdK (ordOf β % κ.ord) (Ordinal.mod_lt (ordOf β) hκpos.ne')) =
        cyl := by
    rw [hrEq]; exact (ordEquivBaireCyl hκ).apply_symm_apply cyl
  simp only [finalSegBaireMap, dite_eq_right hnotlt]
  rw [hcylEq]
  simp [cyl, hi]

/-- `FinalSegBaire κ` (`ℵ₀ ≤ κ`, `Order.succ κ ≤ κ ^ ℵ₀`): realizes
`(κ, Order.succ κ, Order.succ κ, κ, ℵ₀, Order.succ κ)` in pure ZFC. -/
abbrev FinalSegBaire (κ : Cardinal.{0}) (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) : Type :=
  FinalSegTop κ (finalSegBaireMap hκ hle)

namespace FinalSegBaire

theorem t2Space {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    T2Space (FinalSegBaire κ hκ hle) :=
  FinalSegTop.t2Space_of_injective (finalSegBaireMap_injective hκ hle)

theorem isOpen_firstCoord {κ : Cardinal.{0}} (a : κ.out) :
    IsOpen {f : BaireSpace κ | f.toSeq 0 = a} := by
  have hEq : {f : BaireSpace κ | f.toSeq 0 = a} = BaireSpace.cyl ⟨fun _ ↦ a⟩ 1 := by
    ext f; simp [BaireSpace.cyl]
  rw [hEq]
  exact BaireSpace.isOpen_cyl _ 1

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    cellularity (FinalSegBaire κ hκ hle) = κ := by
  have hwB : weight (BaireSpace κ) = κ := congrFun (classicSixVec_baireSpace hκ) 2
  refine le_antisymm
    ((FinalSegTop.cellularity_le_weight_of_cofinal (finalSegBaireMap_cofinal hκ hle)).trans hwB.le)
    ?_
  have hκlt : κ.ord < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord, Cardinal.card_ord]; exact Order.lt_succ κ
  let cell : κ.out → Set (FinalSegBaire κ hκ hle) := fun a ↦
    {y | (finalSegBaireMap hκ hle y.idx).toSeq 0 = a}
  have hcell_open : ∀ a, IsOpen (cell a) ∧ (cell a).Nonempty := by
    intro a
    refine ⟨(isOpen_firstCoord a).preimage FinalSegTop.continuous_map, ?_⟩
    let α := (ordEquivOut κ).symm a
    let y : FinalSegBaire κ hκ hle := ⟨ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt)⟩
    have hlt : ordOf y.idx < κ.ord := by simpa [y] using ordOfK_lt α
    have hof : ofOrdK (ordOf y.idx) hlt = α := ordOfK_injective (by simp [y])
    refine ⟨y, ?_⟩
    simp [cell, finalSegBaireMap, dite_eq_left hlt, hof, α]
  have hcell_disj : Pairwise (Disjoint on cell) := by
    intro a b hab
    change Disjoint (cell a) (cell b)
    rw [Set.disjoint_left]
    intro y ha hb
    exact hab (ha.symm.trans hb)
  have hcell_inj : Injective cell := by
    intro a b hEq
    obtain ⟨y, hy⟩ := (hcell_open a).2
    have hy' : y ∈ cell b := hEq ▸ hy
    exact hy.symm.trans hy'
  have hmem_le : #(range cell) ≤ cellularity (FinalSegBaire κ hκ hle) :=
    mk_le_cellularity (U := range cell)
      (by rintro _ ⟨a, rfl⟩; exact hcell_open a)
      (by
        rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
        exact hcell_disj (fun h ↦ hne (h ▸ rfl)))
  rwa [Cardinal.mk_range_eq _ hcell_inj, Cardinal.mk_out] at hmem_le

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    lindelofDegree (FinalSegBaire κ hκ hle) = κ := by
  have hwB : weight (BaireSpace κ) = κ := congrFun (classicSixVec_baireSpace hκ) 2
  refine le_antisymm (FinalSegTop.lindelofDegree_le_weight.trans hwB.le) ?_
  have hκlt : κ.ord < (Order.succ κ).ord := by
    rw [Cardinal.lt_ord, Cardinal.card_ord]; exact Order.lt_succ κ
  let tail : Set (FinalSegBaire κ hκ hle) := {y | ofOrd κ.ord hκlt ≤ y.idx}
  let slice : OrdIdx κ → Set (FinalSegBaire κ hκ hle) := fun α ↦
    {y | ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt) ≤ y.idx ∧
      (finalSegBaireMap hκ hle y.idx).toSeq 0 = ordEquivOut κ α}
  let 𝒰 : Set (Set (FinalSegBaire κ hκ hle)) := insert tail (range slice)
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U (rfl | ⟨α, rfl⟩)
    · exact FinalSegTop.isOpen_tail (ofOrd κ.ord hκlt)
    · exact FinalSegTop.isOpen_tail_inter (ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt))
        (isOpen_firstCoord (ordEquivOut κ α))
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext y; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hy : ordOf y.idx < κ.ord
    · let α : OrdIdx κ := ofOrdK (ordOf y.idx) hy
      refine ⟨slice α, Or.inr ⟨α, rfl⟩, ?_, ?_⟩
      · rw [← ordOf_le_iff, ordOf_ofOrd]; simp [α]
      · simp [finalSegBaireMap, dite_eq_left hy, α]
    · refine ⟨tail, mem_insert _ _, ?_⟩
      change ofOrd κ.ord hκlt ≤ y.idx
      rw [← ordOf_le_iff, ordOf_ofOrd]; exact not_lt.mp hy
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := exists_subcover_mk_le_lindelofDegree h𝒰open h𝒰cov
  have hslice_in : ∀ α : OrdIdx κ, slice α ∈ 𝒱 := by
    intro α
    let yα : FinalSegBaire κ hκ hle := ⟨ofOrd (ordOfK α) ((ordOfK_lt α).trans hκlt)⟩
    rcases mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ yα) with ⟨V, hV𝒱, hyV⟩
    rcases h𝒱sub hV𝒱 with rfl | ⟨β, rfl⟩
    · have hle' : κ.ord ≤ ordOfK α := by
        have h := ordOf_le_iff.mpr hyV
        simpa [yα] using h
      exact absurd (ordOfK_lt α) (not_lt.mpr hle')
    · have hval := hyV.2
      have hlt : ordOf yα.idx < κ.ord := by simpa [yα] using ordOfK_lt α
      simp only [finalSegBaireMap, dite_eq_left hlt] at hval
      have hEq := (ordEquivOut κ).injective hval
      have hβα : β = α := ordOfK_injective (by
        have := congrArg ordOfK hEq
        simpa [yα] using this.symm)
      exact hβα ▸ hV𝒱
  have hinj : Injective (fun α : OrdIdx κ ↦ (⟨slice α, hslice_in α⟩ : 𝒱)) := by
    intro α₁ α₂ h
    have hEq : slice α₁ = slice α₂ := congrArg Subtype.val h
    let y₁ : FinalSegBaire κ hκ hle := ⟨ofOrd (ordOfK α₁) ((ordOfK_lt α₁).trans hκlt)⟩
    have hlt₁ : ordOf y₁.idx < κ.ord := by simpa [y₁] using ordOfK_lt α₁
    have hy₁ : y₁ ∈ slice α₂ := by
      rw [← hEq]
      refine ⟨le_rfl, ?_⟩
      have hof : ofOrdK (ordOf y₁.idx) hlt₁ = α₁ := ordOfK_injective (by simp [y₁])
      simp [finalSegBaireMap, dite_eq_left hlt₁, hof]
    have hval := hy₁.2
    simp only [finalSegBaireMap, dite_eq_left hlt₁] at hval
    have hEq' := (ordEquivOut κ).injective hval
    exact ordOfK_injective (by have := congrArg ordOfK hEq'; simpa [y₁] using this)
  exact (mk_ordIdx κ).symm.le.trans ((Cardinal.mk_le_of_injective hinj).trans h𝒱card)

theorem character_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    character (FinalSegBaire κ hκ hle) = (ℵ₀ : Cardinal.{0}) := by
  have hχB : character (BaireSpace κ) = ℵ₀ := congrFun (classicSixVec_baireSpace hκ) 4
  exact le_antisymm (FinalSegTop.character_le.trans hχB.le) (aleph0_le_character _)

end FinalSegBaire

/-- Exact Classic Six vector of `FinalSegBaire κ` (`(κ, κ⁺, κ⁺, κ, ℵ₀, κ⁺)`) in pure ZFC whenever
`ℵ₀ ≤ κ` and `Order.succ κ ≤ κ ^ ℵ₀`. -/
theorem classicSixVec_finalSegBaire {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hle : Order.succ κ ≤ κ ^ (ℵ₀ : Cardinal.{0})) :
    classicSixVec (FinalSegBaire κ hκ hle) =
      ![κ, Order.succ κ, Order.succ κ, κ, (ℵ₀ : Cardinal.{0}), Order.succ κ] := by
  have hχB : character (BaireSpace κ) = ℵ₀ := congrFun (classicSixVec_baireSpace hκ) 4
  ext i; fin_cases i
  · exact FinalSegBaire.cellularity_eq hκ hle
  · exact FinalSegTop.density_eq hκ
  · exact FinalSegTop.weight_eq hκ (hχB.le.trans (hκ.trans (Order.le_succ κ)))
  · exact FinalSegBaire.lindelofDegree_eq hκ hle
  · exact FinalSegBaire.character_eq hκ hle
  · exact FinalSegTop.card_eq hκ

/-! ### Part 4: `LexCube κ`, `SplitLexCube κ`, and `IndepTailApex (SplitLexCube κ × SplitLexCube κ)`
-/

/-- The lexicographically ordered Cantor cube `2 ^ (κ.ord)` on `OrdIdx κ → Bool`. -/
structure LexCube (κ : Cardinal.{0}) : Type where
  /-- The underlying Boolean function on `OrdIdx κ`. -/
  toFun : OrdIdx κ → Bool

namespace LexCube

variable {κ : Cardinal.{0}}

theorem toFun_injective : Injective (toFun (κ := κ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

/-- Strict lexicographic order on `LexCube κ`. -/
def ltRel (f g : LexCube κ) : Prop :=
  ∃ α : OrdIdx κ, (∀ β < α, f.toFun β = g.toFun β) ∧ f.toFun α = false ∧ g.toFun α = true

theorem ltRel_irrefl (f : LexCube κ) : ¬ ltRel f f := by
  rintro ⟨α, _, h1, h2⟩; rw [h1] at h2; cases h2

theorem ltRel_trans {f g h : LexCube κ} (hfg : ltRel f g) (hgh : ltRel g h) : ltRel f h := by
  rcases hfg with ⟨α, hαeq, hfα, hgα⟩
  rcases hgh with ⟨β, hβeq, hgβ, hhβ⟩
  rcases lt_trichotomy α β with hlt | rfl | hgt
  · refine ⟨α, fun γ hγ ↦ (hαeq γ hγ).trans (hβeq γ (hγ.trans hlt)), hfα, ?_⟩
    rw [← hβeq α hlt, hgα]
  · rw [hgα] at hgβ; cases hgβ
  · refine ⟨β, fun γ hγ ↦ (hαeq γ (hγ.trans hgt)).trans (hβeq γ hγ), ?_, hhβ⟩
    rw [hαeq β hgt, hgβ]

theorem ltRel_trichotomy (f g : LexCube κ) : ltRel f g ∨ f = g ∨ ltRel g f := by
  by_cases hEq : f = g
  · exact Or.inr (Or.inl hEq)
  · have hne : ({α : OrdIdx κ | f.toFun α ≠ g.toFun α}).Nonempty := by
      by_contra h
      rw [Set.not_nonempty_iff_eq_empty] at h
      apply hEq
      apply toFun_injective
      funext α
      by_contra hdiff
      have : α ∈ ({β : OrdIdx κ | f.toFun β ≠ g.toFun β}) := hdiff
      rw [h] at this; exact this
    let α := WellFounded.min wellFounded_lt {β : OrdIdx κ | f.toFun β ≠ g.toFun β} hne
    have hαmem : f.toFun α ≠ g.toFun α :=
      WellFounded.min_mem wellFounded_lt {β : OrdIdx κ | f.toFun β ≠ g.toFun β} hne
    have hαmin : ∀ β < α, f.toFun β = g.toFun β := by
      intro β hβ
      by_contra hdiff
      exact WellFounded.not_lt_min wellFounded_lt {γ : OrdIdx κ | f.toFun γ ≠ g.toFun γ} hdiff hβ
    cases hf : f.toFun α <;> cases hg : g.toFun α
    · exact absurd (hf.trans hg.symm) hαmem
    · exact Or.inl ⟨α, hαmin, hf, hg⟩
    · exact Or.inr (Or.inr ⟨α, fun β hβ ↦ (hαmin β hβ).symm, hg, hf⟩)
    · exact absurd (hf.trans hg.symm) hαmem

noncomputable instance instLinearOrder : LinearOrder (LexCube κ) where
  le f g := f = g ∨ ltRel f g
  lt f g := ltRel f g
  le_refl _ := Or.inl rfl
  le_trans f g h hfg hgh := by
    rcases hfg with rfl | h1
    · exact hgh
    · rcases hgh with rfl | h2
      · exact Or.inr h1
      · exact Or.inr (ltRel_trans h1 h2)
  lt_iff_le_not_ge f g := by
    constructor
    · intro h
      refine ⟨Or.inr h, ?_⟩
      rintro (rfl | h')
      · exact ltRel_irrefl _ h
      · exact ltRel_irrefl _ (ltRel_trans h h')
    · rintro ⟨rfl | h, hnot⟩
      · exact absurd (Or.inl rfl) hnot
      · exact h
  le_antisymm f g hfg hgf := by
    rcases hfg with rfl | h1
    · rfl
    · rcases hgf with rfl | h2
      · rfl
      · exact absurd (ltRel_trans h1 h2) (ltRel_irrefl f)
  le_total f g := by
    rcases ltRel_trichotomy f g with h | rfl | h
    · exact Or.inl (Or.inr h)
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inr h)
  toDecidableLE := Classical.decRel _

/-- Coordinatewise recursion computing the lexicographic supremum of `S : Set (LexCube κ)`. -/
noncomputable def sSupFun (S : Set (LexCube κ)) : OrdIdx κ → Bool :=
  wellFounded_lt.fix fun α rec ↦
    @decide (∃ f ∈ S, (∀ β (hβ : β < α), f.toFun β = rec β hβ) ∧ f.toFun α = true)
      (Classical.propDecidable _)

theorem sSupFun_eq (S : Set (LexCube κ)) (α : OrdIdx κ) :
    sSupFun S α =
      @decide (∃ f ∈ S, (∀ β < α, f.toFun β = sSupFun S β) ∧ f.toFun α = true)
        (Classical.propDecidable _) := by
  rw [sSupFun, WellFounded.fix_eq]

/-- Bitwise complement involution on `LexCube κ` (order-reversing). -/
def flip (f : LexCube κ) : LexCube κ := ⟨fun α ↦ !f.toFun α⟩

@[simp]
theorem flip_flip (f : LexCube κ) : flip (flip f) = f := by
  apply toFun_injective; funext α; simp [flip]

theorem flip_lt_flip {f g : LexCube κ} : flip f < flip g ↔ g < f := by
  constructor
  · rintro ⟨α, heq, hf, hg⟩
    refine ⟨α, fun β hβ ↦ ?_, ?_, ?_⟩
    · have h := heq β hβ; simp only [flip] at h
      cases h1 : f.toFun β <;> cases h2 : g.toFun β <;> simp_all
    · simp only [flip] at hg; cases h : g.toFun α <;> simp [h] at hg ⊢
    · simp only [flip] at hf; cases h : f.toFun α <;> simp [h] at hf ⊢
  · rintro ⟨α, heq, hg, hf⟩
    refine ⟨α, fun β hβ ↦ ?_, ?_, ?_⟩
    · simp only [flip, heq β hβ]
    · simp only [flip, hf]; rfl
    · simp only [flip, hg]; rfl

theorem flip_le_flip {f g : LexCube κ} : flip f ≤ flip g ↔ g ≤ f := by
  change (flip f = flip g ∨ flip f < flip g) ↔ (g = f ∨ g < f)
  constructor
  · rintro (h | h)
    · left; have := congrArg flip h; simpa using this.symm
    · right; exact flip_lt_flip.mp h
  · rintro (rfl | h)
    · left; rfl
    · right; exact flip_lt_flip.mpr h

theorem isLUB_sSupFun (S : Set (LexCube κ)) : IsLUB S ⟨sSupFun S⟩ := by
  refine ⟨fun f hfS ↦ ?_, fun u hu ↦ ?_⟩
  · by_cases hEq : f = ⟨sSupFun S⟩
    · exact Or.inl hEq
    · rcases ltRel_trichotomy f ⟨sSupFun S⟩ with hlt | hEq' | hgt
      · exact Or.inr hlt
      · exact Or.inl hEq'
      · exfalso
        rcases hgt with ⟨α, hαeq, hsα, hfα⟩
        have htrue : sSupFun S α = true := by
          rw [sSupFun_eq]
          exact @decide_eq_true _ (Classical.propDecidable _)
            ⟨f, hfS, fun β hβ ↦ (hαeq β hβ).symm, hfα⟩
        change sSupFun S α = false at hsα
        rw [htrue] at hsα; cases hsα
  · by_cases hEq : ⟨sSupFun S⟩ = u
    · exact Or.inl hEq
    · rcases ltRel_trichotomy ⟨sSupFun S⟩ u with hlt | hEq' | hgt
      · exact Or.inr hlt
      · exact Or.inl hEq'
      · exfalso
        rcases hgt with ⟨α, hαeq, huα, hsα⟩
        change sSupFun S α = true at hsα
        rw [sSupFun_eq] at hsα
        obtain ⟨f, hfS, hfpref, hfα⟩ := @of_decide_eq_true _ (Classical.propDecidable _) hsα
        have huf : u < f := ⟨α, fun β hβ ↦ (hαeq β hβ).trans (hfpref β hβ).symm, huα, hfα⟩
        exact not_lt.mpr (hu hfS) huf

theorem isGLB_sInfFun (S : Set (LexCube κ)) : IsGLB S (flip ⟨sSupFun (flip '' S)⟩) := by
  have hlub := isLUB_sSupFun (flip '' S)
  refine ⟨fun f hfS ↦ ?_, fun l hl ↦ ?_⟩
  · rw [← flip_flip f, flip_le_flip]
    exact hlub.1 ⟨f, hfS, rfl⟩
  · rw [← flip_flip l, flip_le_flip]
    refine hlub.2 ?_
    rintro _ ⟨f, hfS, rfl⟩
    exact flip_le_flip.mpr (hl hfS)

noncomputable instance instBoundedOrder : BoundedOrder (LexCube κ) where
  top := ⟨fun _ ↦ true⟩
  bot := ⟨fun _ ↦ false⟩
  le_top f := by
    by_cases h : f = ⟨fun _ ↦ true⟩
    · exact Or.inl h
    · rcases ltRel_trichotomy f ⟨fun _ ↦ true⟩ with hlt | heq | ⟨α, _, h1, _⟩
      · exact Or.inr hlt
      · exact Or.inl heq
      · cases h1
  bot_le f := by
    by_cases h : ⟨fun _ ↦ false⟩ = f
    · exact Or.inl h
    · rcases ltRel_trichotomy ⟨fun _ ↦ false⟩ f with hlt | heq | ⟨α, _, _, h2⟩
      · exact Or.inr hlt
      · exact Or.inl heq
      · cases h2

noncomputable instance instCompleteLattice : CompleteLattice (LexCube κ) where
  sSup S := ⟨sSupFun S⟩
  sInf S := flip ⟨sSupFun (flip '' S)⟩
  isLUB_sSup S := isLUB_sSupFun S
  isGLB_sInf S := isGLB_sInfFun S

noncomputable instance instCompleteLinearOrder : CompleteLinearOrder (LexCube κ) where
  __ := instLinearOrder
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

theorem card_eq {κ : Cardinal.{0}} :
    #(LexCube κ) = (2 : Cardinal.{0}) ^ κ := by
  have e : LexCube κ ≃ (OrdIdx κ → Bool) := ⟨toFun, LexCube.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, mk_ordIdx, Cardinal.mk_bool,
    Cardinal.lift_ofNat, Cardinal.lift_uzero]

end LexCube

/-- Complete lattice on `Bool` (for building `CompleteLinearOrder (LexCube κ ×ₗ Bool)`). -/
@[instance_reducible]
noncomputable def boolCompleteLattice : CompleteLattice Bool where
  sSup s := @decide (true ∈ s) (Classical.propDecidable _)
  sInf s := @decide (false ∉ s) (Classical.propDecidable _)
  isLUB_sSup s := by
    refine ⟨fun b hb ↦ ?_, fun u hu ↦ ?_⟩
    · cases b
      · exact Bool.false_le _
      · rw [@decide_eq_true _ (Classical.propDecidable _) hb]
    · cases u
      · by_cases ht : true ∈ s
        · exact absurd (hu ht) (by decide)
        · rw [@decide_eq_false _ (Classical.propDecidable _) ht]
      · exact Bool.le_true _
  isGLB_sInf s := by
    refine ⟨fun b hb ↦ ?_, fun l hl ↦ ?_⟩
    · cases b
      · rw [@decide_eq_false _ (Classical.propDecidable _) (not_not.mpr hb)]
      · exact Bool.le_true _
    · cases l
      · exact Bool.false_le _
      · by_cases hf : false ∈ s
        · exact absurd (hl hf) (by decide)
        · rw [@decide_eq_true _ (Classical.propDecidable _) hf]

/-- Complete linear order on `Bool` (for building `CompleteLinearOrder (LexCube κ ×ₗ Bool)`). -/
@[instance_reducible]
noncomputable def boolCompleteLinearOrder : CompleteLinearOrder Bool where
  __ := (inferInstance : LinearOrder Bool)
  __ := boolCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra Bool

/-- The split lexicographic cube `SplitLexCube κ := LexCube κ ×ₗ Bool` with the order topology.
It is compact Hausdorff of cardinality `2 ^ κ`, has `κ` isolated points, has density `≤ κ` under
`∀ a < κ.ord, 2 ^ a.card ≤ κ`, and its square carries a full-size anti-diagonal discrete witness. -/
abbrev SplitLexCube (κ : Cardinal.{0}) : Type :=
  LexCube κ ×ₗ Bool

namespace SplitLexCube

open Prod.Lex

noncomputable instance instCompleteLinearOrder (κ : Cardinal.{0}) :
    CompleteLinearOrder (SplitLexCube κ) := by
  letI : CompleteLinearOrder Bool := boolCompleteLinearOrder
  exact TopologyByExample.ProdLex.instCompleteLinearOrder

noncomputable instance instTopologicalSpace (κ : Cardinal.{0}) :
    TopologicalSpace (SplitLexCube κ) :=
  Preorder.topology (SplitLexCube κ)

instance instOrderTopology (κ : Cardinal.{0}) : OrderTopology (SplitLexCube κ) :=
  ⟨rfl⟩

instance instCompactSpace (κ : Cardinal.{0}) : CompactSpace (SplitLexCube κ) :=
  @compactSpace_of_completeLinearOrder (SplitLexCube κ) (instCompleteLinearOrder κ)
    (instTopologicalSpace κ) (instOrderTopology κ)

instance instT2Space (κ : Cardinal.{0}) : T2Space (SplitLexCube κ) :=
  inferInstance

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (SplitLexCube κ) := by
  have hinf : Infinite (LexCube κ) := by
    rw [← Cardinal.aleph0_le_mk_iff, LexCube.card_eq]
    exact hκ.trans (Cardinal.cantor κ).le
  exact Infinite.of_injective (fun f : LexCube κ ↦ toLex (f, false))
    fun _ _ h ↦ congrArg Prod.fst (toLex.injective h)

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (SplitLexCube κ) = (2 : Cardinal.{0}) ^ κ := by
  have : Infinite (SplitLexCube κ) := infinite hκ
  rw [card_eq_mk]
  have e : SplitLexCube κ ≃ LexCube κ × Bool :=
    ⟨ofLex, toLex, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    LexCube.card_eq, Cardinal.mk_bool]
  have hinf : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have h2le : (2 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ :=
    (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀).trans hinf
  exact Cardinal.mul_eq_left hinf h2le (by norm_num)

/-- `SplitLexCube κ` has `κ` distinct isolated points `(f_α, true)` where
`f_α β = decide (α < β)`. -/
theorem cellularity_ge {κ : Cardinal.{0}} :
    κ ≤ cellularity (SplitLexCube κ) := by
  let f : OrdIdx κ → LexCube κ := fun α ↦ ⟨fun β ↦ @decide (α < β) (Classical.propDecidable _)⟩
  let g : OrdIdx κ → LexCube κ := fun α ↦ ⟨fun β ↦ @decide (β = α) (Classical.propDecidable _)⟩
  have hfg : ∀ α : OrdIdx κ, f α < g α := fun α ↦ by
    refine ⟨α, fun β hβ ↦ ?_, ?_, ?_⟩
    · have h1 : ¬ α < β := not_lt.mpr hβ.le
      have h2 : β ≠ α := hβ.ne
      classical
      simp [f, g, h1, h2]
    · classical
      simp [f]
    · classical
      simp [g]
  have hno_between : ∀ α : OrdIdx κ, ∀ h : LexCube κ, f α < h → g α ≤ h := by
    intro α h ⟨γ, hγeq, hfγ, hhγ⟩
    have hγle : γ ≤ α := by
      by_contra hlt
      have hαlt : α < γ := not_le.mp hlt
      have : (f α).toFun γ = true := @decide_eq_true _ (Classical.propDecidable _) hαlt
      rw [this] at hfγ; cases hfγ
    rcases hγle.lt_or_eq with hγlt | hγEq
    · right
      refine ⟨γ, fun δ hδ ↦ ?_, ?_, hhγ⟩
      · have h1 : ¬ α < δ := not_lt.mpr (hδ.trans hγlt).le
        have h2 : δ ≠ α := (hδ.trans hγlt).ne
        have h3 := hγeq δ hδ
        have hfδ : (f α).toFun δ = false := @decide_eq_false _ (Classical.propDecidable _) h1
        have hgδ : (g α).toFun δ = false := @decide_eq_false _ (Classical.propDecidable _) h2
        rw [hfδ] at h3; rw [hgδ]; exact h3
      · have h2 : γ ≠ α := hγlt.ne
        classical
        simp [g, h2]
    · subst hγEq
      by_cases hEq : g γ = h
      · exact Or.inl hEq
      · rcases LexCube.ltRel_trichotomy (g γ) h with hlt | hEq' | hgt
        · exact Or.inr hlt
        · exact Or.inl hEq'
        · exfalso
          rcases hgt with ⟨δ, hδeq, hhδ, hgδ⟩
          have hδγ : δ = γ := @of_decide_eq_true _ (Classical.propDecidable _) hgδ
          subst hδγ
          rw [hhγ] at hhδ; cases hhδ
  have hisOpen : ∀ α : OrdIdx κ, IsOpen ({toLex (f α, true)} : Set (SplitLexCube κ)) := by
    intro α
    have hEq : ({toLex (f α, true)} : Set (SplitLexCube κ)) =
        Set.Ioo (toLex (f α, false)) (toLex (g α, false)) := by
      ext p
      obtain ⟨⟨h, b⟩, rfl⟩ := toLex.surjective p
      simp only [mem_singleton_iff, mem_Ioo, toLex_lt_toLex]
      constructor
      · intro hpEq
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj (toLex.injective hpEq)
        exact ⟨Or.inr ⟨rfl, Bool.false_lt_true⟩, Or.inl (hfg α)⟩
      · rintro ⟨(hlt1 | ⟨hEq1, hb1⟩), (hlt2 | ⟨hEq2, hb2⟩)⟩
        · exact absurd (hno_between α h hlt1) (not_le.mpr hlt2)
        · exact absurd hb2 (not_lt.mpr (Bool.false_le b))
        · cases b
          · exact absurd hb1 (by decide)
          · exact congrArg toLex (Prod.ext hEq1.symm rfl)
        · exact absurd hb2 (not_lt.mpr (Bool.false_le b))
    rw [hEq]
    exact isOpen_Ioo
  let cell : OrdIdx κ → Set (SplitLexCube κ) := fun α ↦ {toLex (f α, true)}
  have hf_inj : Injective f := by
    intro α β h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hval := congrFun (congrArg LexCube.toFun h) β
      have h1 : @decide (α < β) (Classical.propDecidable _) = true :=
        @decide_eq_true _ (Classical.propDecidable _) hlt
      have h2 : @decide (β < β) (Classical.propDecidable _) = false := by
        classical
        simp
      change @decide (α < β) (Classical.propDecidable _) =
        @decide (β < β) (Classical.propDecidable _) at hval
      rw [h1, h2] at hval; cases hval
    · have hval := congrFun (congrArg LexCube.toFun h) α
      have h1 : @decide (α < α) (Classical.propDecidable _) = false := by
        classical
        simp
      have h2 : @decide (β < α) (Classical.propDecidable _) = true :=
        @decide_eq_true _ (Classical.propDecidable _) hgt
      change @decide (α < α) (Classical.propDecidable _) =
        @decide (β < α) (Classical.propDecidable _) at hval
      rw [h1, h2] at hval; cases hval
  have hcell_inj : Injective cell := fun α β h ↦ by
    have hmem : toLex (f α, true) ∈ cell β := h ▸ mem_singleton _
    exact hf_inj (congrArg Prod.fst (toLex.injective (mem_singleton_iff.mp hmem)))
  have hle : #(range cell) ≤ cellularity (SplitLexCube κ) :=
    mk_le_cellularity (U := range cell)
      (by rintro _ ⟨α, rfl⟩; exact ⟨hisOpen α, singleton_nonempty _⟩)
      (by
        rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
        change Disjoint (cell α) (cell β)
        rw [Set.disjoint_left]
        rintro _ rfl hmem
        exact hne (congrArg cell (hf_inj (congrArg Prod.fst
          (toLex.injective (mem_singleton_iff.mp hmem))))))
  rw [Cardinal.mk_range_eq _ hcell_inj, mk_ordIdx] at hle
  exact hle

/-- Density upper bound for `SplitLexCube κ`: if `∀ a < κ.ord, 2 ^ a.card ≤ κ`, then
`density (SplitLexCube κ) ≤ κ` (witnessed by eventually-constant functions). -/
theorem density_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hSmall : ∀ a : Ordinal.{0}, a < κ.ord → (2 : Cardinal.{0}) ^ a.card ≤ κ) :
    density (SplitLexCube κ) ≤ κ := by
  let D : Set (SplitLexCube κ) :=
    {p | ∃ α : OrdIdx κ, (∀ β : OrdIdx κ, α < β → (ofLex p).1.toFun β = false) ∨
      (∀ β : OrdIdx κ, α < β → (ofLex p).1.toFun β = true)}
  have hDdense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨p, hpU⟩
    -- Every nonempty open set in a `LinearOrder` with `OrderTopology` contains an open interval.
    have hnhds : U ∈ 𝓝 p := hU.mem_nhds hpU
    -- Use the order-topology basis of open intervals `Iio`, `Ioi`, `Ioo`.
    by_cases htop : p = ⊤
    · subst htop
      refine ⟨⊤, hpU, ?_⟩
      have h0lt : (0 : Ordinal.{0}) < κ.ord :=
        Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos hκ)
      exact ⟨ofOrdK 0 h0lt, Or.inr fun _ _ ↦ rfl⟩
    · by_cases hbot : p = ⊥
      · subst hbot
        refine ⟨⊥, hpU, ?_⟩
        have h0lt : (0 : Ordinal.{0}) < κ.ord :=
          Cardinal.ord_pos.mpr (lt_of_lt_of_le Cardinal.aleph0_pos hκ)
        exact ⟨ofOrdK 0 h0lt, Or.inl fun _ _ ↦ rfl⟩
      · have hlt_top : p < ⊤ := lt_top_iff_ne_top.mpr htop
        have hbot_lt : ⊥ < p := bot_lt_iff_ne_bot.mpr hbot
        obtain ⟨a, b, ⟨hap, hpb⟩, hIoo⟩ :=
          (mem_nhds_iff_exists_Ioo_subset' ⟨⊥, hbot_lt⟩ ⟨⊤, hlt_top⟩).mp hnhds
        -- Find a point of `D` in `Ioo a b` (which contains `p`).
        -- Wait: either `p ∈ D`, or `p.1` is neither eventually false nor eventually true!
        by_cases hpD : p ∈ D
        · exact ⟨p, hpU, hpD⟩
        · obtain ⟨⟨f, c⟩, rfl⟩ := toLex.surjective p
          obtain ⟨⟨fa, ca⟩, rfl⟩ := toLex.surjective a
          obtain ⟨⟨fb, cb⟩, rfl⟩ := toLex.surjective b
          have hfa_le : fa ≤ f := monotone_fst _ _ hap.le
          have hf_le_fb : f ≤ fb := monotone_fst _ _ hpb.le
          -- Subcase 1: `fa < f`. Let `α` be the least coordinate where `fa α < f α`.
          by_cases h1 : fa < f
          · rcases h1 with ⟨α, hαeq, hfaα, hfα⟩
            let g : LexCube κ :=
              ⟨fun β ↦ if β < α then fa.toFun β else if β = α then true else false⟩
            have hfa_lt_g : fa < g := ⟨α, fun β hβ ↦ by simp [g, hβ], hfaα, by simp [g]⟩
            have hg_le_f : g ≤ f := by
              by_cases hEq : g = f
              · exact Or.inl hEq
              · rcases LexCube.ltRel_trichotomy g f with hlt | hEq' | hgt
                · exact Or.inr hlt
                · exact Or.inl hEq'
                · exfalso
                  rcases hgt with ⟨γ, hγeq, hfγ, hgγ⟩
                  rcases lt_trichotomy γ α with hlt | rfl | hgt'
                  · have h1' := hαeq γ hlt
                    simp only [g, ite_eq_left hlt] at hgγ
                    rw [h1', hfγ] at hgγ; cases hgγ
                  · rw [hfα] at hfγ; cases hfγ
                  · simp only [g, ite_eq_right (not_lt.mpr hgt'.le), ite_eq_right hgt'.ne'] at hgγ
                    cases hgγ
            have hgD : toLex (g, false) ∈ D :=
              ⟨α, Or.inl fun β hβ ↦ by
                simp only [ofLex_toLex, g, ite_eq_right (not_lt.mpr hβ.le), ite_eq_right hβ.ne']⟩
            have ha_lt : toLex (fa, ca) < toLex (g, false) := toLex_lt_toLex.mpr (Or.inl hfa_lt_g)
            have hg_lt_b : toLex (g, false) < toLex (fb, cb) := by
              rcases hg_le_f.lt_or_eq with hlt | rfl
              · exact toLex_lt_toLex.mpr (Or.inl (hlt.trans_le hf_le_fb))
              · rcases hf_le_fb.lt_or_eq with hlt | rfl
                · exact toLex_lt_toLex.mpr (Or.inl hlt)
                · exact lt_of_le_of_lt
                    (show toLex (g, false) ≤ toLex (g, c) from
                      toLex_le_toLex.mpr (Or.inr ⟨rfl, Bool.false_le c⟩)) hpb
            exact ⟨toLex (g, false), hIoo ⟨ha_lt, hg_lt_b⟩, hgD⟩
          · -- Subcase 2: `fa = f`, so `ca = false`, `c = true`, and `f < fb`!
            have hfaEq : fa = f := le_antisymm hfa_le (not_lt.mp h1)
            rw [hfaEq] at hap
            have hfb_gt : f < fb := by
              rcases toLex_lt_toLex.mp hap with hlt | ⟨_, hca⟩
              · exact absurd hlt (lt_irrefl _)
              · have hc : c = true := by
                  cases c
                  · exfalso; exact absurd hca (not_lt.mpr (Bool.false_le _))
                  · rfl
                subst hc
                rcases toLex_lt_toLex.mp hpb with hlt | ⟨_, hcb⟩
                · exact hlt
                · exact absurd hcb (not_lt.mpr (Bool.le_true _))
            rcases hfb_gt with ⟨α, hαeq, hfα, hfbα⟩
            -- Since `toLex (f, c) ∉ D`, `f` is NOT eventually `true` after `α`, so there is `γ > α`
            -- with `f γ = false`!
            have hex : ∃ γ : OrdIdx κ, α < γ ∧ f.toFun γ = false := by
              by_contra hall
              push Not at hall
              apply hpD
              refine ⟨α, Or.inr fun β hβ ↦ ?_⟩
              cases hval : f.toFun β
              · exact absurd hval (hall β hβ)
              · exact hval
            obtain ⟨γ, hαγ, hfγ⟩ := hex
            let h : LexCube κ :=
              ⟨fun β ↦ if β < γ then f.toFun β else if β = γ then true else false⟩
            have hf_lt_h : f < h := ⟨γ, fun β hβ ↦ by simp [h, hβ], hfγ, by simp [h]⟩
            have hh_lt_fb : h < fb := by
              refine ⟨α, fun β hβ ↦ ?_, ?_, hfbα⟩
              · simp only [h, ite_eq_left (hβ.trans hαγ)]; exact hαeq β hβ
              · simp only [h, ite_eq_left hαγ]; exact hfα
            have hhD : toLex (h, false) ∈ D :=
              ⟨γ, Or.inl fun β hβ ↦ by
                simp only [ofLex_toLex, h, ite_eq_right (not_lt.mpr hβ.le), ite_eq_right hβ.ne']⟩
            exact ⟨toLex (h, false), hIoo ⟨toLex_lt_toLex.mpr (Or.inl (hfaEq.symm ▸ hf_lt_h)),
              toLex_lt_toLex.mpr (Or.inl hh_lt_fb)⟩, hhD⟩
  -- Cardinality `#D ≤ κ`: each `p ∈ D` is determined by `(α, b_tail, c, f|_{≤ α})`.
  have hDmk : #D ≤ κ := by
    let Code : Type := Σ α : OrdIdx κ, Bool × Bool × ({β : OrdIdx κ // β ≤ α} → Bool)
    let decode : Code → SplitLexCube κ := fun ⟨α, b_tail, c, pref⟩ ↦
      toLex (⟨fun β ↦ if h : β ≤ α then pref ⟨β, h⟩ else b_tail⟩, c)
    have hDsub : D ⊆ range decode := by
      intro p ⟨α, hα⟩
      obtain ⟨⟨f, c⟩, rfl⟩ := toLex.surjective p
      rcases hα with hF | hT
      · refine ⟨⟨α, false, c, fun β ↦ f.toFun β.val⟩, ?_⟩
        apply congrArg toLex
        refine Prod.ext (LexCube.toFun_injective (funext fun β ↦ ?_)) rfl
        by_cases hle : β ≤ α
        · simp [hle]
        · change (if h : β ≤ α then f.toFun β else false) = f.toFun β
          rw [dite_eq_right hle]
          exact (hF β (not_le.mp hle)).symm
      · refine ⟨⟨α, true, c, fun β ↦ f.toFun β.val⟩, ?_⟩
        apply congrArg toLex
        refine Prod.ext (LexCube.toFun_injective (funext fun β ↦ ?_)) rfl
        by_cases hle : β ≤ α
        · simp [hle]
        · change (if h : β ≤ α then f.toFun β else true) = f.toFun β
          rw [dite_eq_right hle]
          exact (hT β (not_le.mp hle)).symm
    have hCode : #Code ≤ κ := by
      have hκlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκ
      calc
        #Code = Cardinal.sum (fun α : OrdIdx κ ↦
            #(Bool × Bool × ({β : OrdIdx κ // β ≤ α} → Bool))) := Cardinal.mk_sigma _
        _ ≤ Cardinal.sum (fun _ : OrdIdx κ ↦ κ) := by
          refine Cardinal.sum_le_sum _ _ fun α ↦ ?_
          have hsucc_lt : Order.succ (ordOfK α) < κ.ord := hκlim.succ_lt (ordOfK_lt α)
          have hIic : #{β : OrdIdx κ // β ≤ α} = (Order.succ (ordOfK α)).card := by
            let e : Set.Iio κ.ord ≃o OrdIdx κ := Ordinal.ToType.mk
            have h1 : Cardinal.lift.{1} #{β : OrdIdx κ // β ≤ α} =
                #(Set.Iio (Order.succ (ordOfK α))) := by
              rw [← Cardinal.mk_uLift]
              refine Cardinal.mk_congr
                { toFun := fun x ↦ ⟨ordOfK x.down.val,
                    Order.lt_succ_iff.mpr (show ordOfK x.down.val ≤ ordOfK α from
                      e.symm.le_iff_le.mpr x.down.property)⟩
                  invFun := fun y ↦ ULift.up ⟨ofOrdK y.val (y.property.trans hsucc_lt), by
                    have hle : y.val ≤ ordOfK α := Order.lt_succ_iff.mp y.property
                    have hle' : e.symm (ofOrdK y.val (y.property.trans hsucc_lt)) ≤ e.symm α := by
                      change (e.symm (e ⟨y.val, y.property.trans hsucc_lt⟩)).val ≤ ordOfK α
                      simpa using hle
                    exact e.symm.le_iff_le.mp hle'⟩
                  left_inv := fun x ↦ by
                    apply ULift.ext; apply Subtype.ext
                    exact ordOfK_injective (by simp)
                  right_inv := fun y ↦ by
                    apply Subtype.ext; simp }
            rw [Ordinal.cardinalMk_Iio] at h1
            exact Cardinal.lift_inj.mp h1
          have hpow : #({β : OrdIdx κ // β ≤ α} → Bool) ≤ κ := by
            rw [Cardinal.mk_arrow, hIic, Cardinal.mk_bool, Cardinal.lift_ofNat, Cardinal.lift_uzero]
            exact hSmall _ hsucc_lt
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
            Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool]
          calc
            (2 : Cardinal.{0}) * (2 * #({β : OrdIdx κ // β ≤ α} → Bool))
                ≤ (2 : Cardinal.{0}) * (2 * κ) :=
              mul_le_mul' le_rfl (mul_le_mul' le_rfl hpow)
            _ = κ := by
              have h2le : (2 : Cardinal.{0}) ≤ κ := (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀).trans hκ
              rw [Cardinal.mul_eq_right hκ h2le (by norm_num),
                Cardinal.mul_eq_right hκ h2le (by norm_num)]
        _ = #(OrdIdx κ) * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = κ * κ := by rw [mk_ordIdx]
        _ = κ := Cardinal.mul_eq_self hκ
    exact (Cardinal.mk_le_mk_of_subset hDsub).trans (Cardinal.mk_range_le.trans hCode)
  exact (density_le_of_dense hDdense).trans (max_le hκ hDmk)

/-- Full-cardinality anti-diagonal discrete witness on `SplitLexCube κ × SplitLexCube κ`. -/
noncomputable def sqDiscreteWitness {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    DiscreteWitness (SplitLexCube κ × SplitLexCube κ) where
  idx := LexCube κ
  mk_idx_eq := by
    have : Infinite (SplitLexCube κ) := infinite hκ
    have hinf : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
    rw [LexCube.card_eq, Cardinal.mk_prod, Cardinal.lift_id,
      ← card_eq_mk, card_eq hκ, Cardinal.mul_eq_self hinf]
  infinite := by have := infinite hκ; infer_instance
  pt f := (toLex (f, true), toLex (LexCube.flip f, true))
  openSet f := Set.Ioi (toLex (f, false)) ×ˢ Set.Ioi (toLex (LexCube.flip f, false))
  isOpen_openSet _ := isOpen_Ioi.prod isOpen_Ioi
  mem_openSet_iff g f := by
    simp only [mem_prod, mem_Ioi, toLex_lt_toLex]
    constructor
    · rintro ⟨h1, h2⟩
      have hfg : f ≤ g := by
        rcases h1 with hlt | ⟨rfl, _⟩
        · exact hlt.le
        · exact le_rfl
      have hgf : g ≤ f := by
        rcases h2 with hlt | ⟨hEq, _⟩
        · exact LexCube.flip_lt_flip.mp hlt |>.le
        · have := congrArg LexCube.flip hEq; simpa using this.symm.le
      exact le_antisymm hgf hfg
    · rintro rfl
      exact ⟨Or.inr ⟨rfl, Bool.false_lt_true⟩, Or.inr ⟨rfl, Bool.false_lt_true⟩⟩

end SplitLexCube

/-- Exact Classic Six vector of `IndepTailApex (SplitLexCube κ × SplitLexCube κ)` whenever
`ℵ₀ ≤ κ` and `∀ a < κ.ord, 2 ^ a.card ≤ κ` (holding at `κ = ℵ₁` under `CH` and at every infinite
successor cardinal under `GCH`): `(κ, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)`. -/
theorem classicSixVec_indepTailApex_splitLexCube_sq {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hSmall : ∀ a : Ordinal.{0}, a < κ.ord → (2 : Cardinal.{0}) ^ a.card ≤ κ) :
    classicSixVec (IndepTailApex (SplitLexCube κ × SplitLexCube κ)
        (SplitLexCube.sqDiscreteWitness hκ)) =
      ![κ, κ, (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ), (2 : Cardinal.{0}) ^ κ] := by
  have : Infinite (SplitLexCube κ) := SplitLexCube.infinite hκ
  rw [classicSixVec_indepTailApex]
  have hL : lindelofDegree (SplitLexCube κ × SplitLexCube κ) = ℵ₀ :=
    lindelofDegree_compact _
  have hX : card (SplitLexCube κ × SplitLexCube κ) = (2 : Cardinal.{0}) ^ κ := by
    rw [card_prod, SplitLexCube.card_eq hκ, max_self]
  have hd_le : density (SplitLexCube κ × SplitLexCube κ) ≤ κ := by
    calc
      density (SplitLexCube κ × SplitLexCube κ)
          ≤ max (density (SplitLexCube κ)) (density (SplitLexCube κ)) :=
        density_prod_le _ _
      _ = density (SplitLexCube κ) := max_self _
      _ ≤ κ := SplitLexCube.density_le hκ hSmall
  have hc_ge : κ ≤ cellularity (SplitLexCube κ × SplitLexCube κ) := by
    refine (SplitLexCube.cellularity_ge (κ := κ)).trans ?_
    exact cellularity_le_of_continuous_surjective continuous_fst Prod.fst_surjective
  have hc : cellularity (SplitLexCube κ × SplitLexCube κ) = κ :=
    le_antisymm ((cellularity_le_density _).trans hd_le) hc_ge
  have hd : density (SplitLexCube κ × SplitLexCube κ) = κ :=
    le_antisymm hd_le (hc_ge.trans (cellularity_le_density _))
  ext i; fin_cases i <;> simp [hc, hd, hL, hX]

/-- Under `CH` (`𝔠 = Order.succ ℵ₀`), `∀ a < (Order.succ ℵ₀).ord, 2 ^ a.card ≤ Order.succ ℵ₀`. -/
theorem small_exp_aleph1_of_ch (hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0})) :
    ∀ a : Ordinal.{0}, a < (Order.succ (ℵ₀ : Cardinal.{0})).ord →
      (2 : Cardinal.{0}) ^ a.card ≤ Order.succ (ℵ₀ : Cardinal.{0}) := by
  intro a ha
  have hle : a.card ≤ ℵ₀ := Order.lt_succ_iff.mp (Cardinal.lt_ord.mp ha)
  calc
    (2 : Cardinal.{0}) ^ a.card ≤ (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.power_le_power_left (by norm_num) hle
    _ = 𝔠 := Cardinal.two_power_aleph0
    _ = Order.succ (ℵ₀ : Cardinal.{0}) := hCH

/-- Under `GCH`, every infinite successor cardinal `Order.succ λ` satisfies
`∀ a < (Order.succ λ).ord, 2 ^ a.card ≤ Order.succ λ`. -/
theorem small_exp_succ_of_gch (hGCH : GCH.{0}) {μ : Cardinal.{0}}
    (hμ : (ℵ₀ : Cardinal.{0}) ≤ μ) :
    ∀ a : Ordinal.{0}, a < (Order.succ μ).ord →
      (2 : Cardinal.{0}) ^ a.card ≤ Order.succ μ := by
  intro a ha
  have hle : a.card ≤ μ := Order.lt_succ_iff.mp (Cardinal.lt_ord.mp ha)
  calc
    (2 : Cardinal.{0}) ^ a.card ≤ (2 : Cardinal.{0}) ^ μ :=
      Cardinal.power_le_power_left (by norm_num) hle
    _ = Order.succ μ := hGCH μ hμ

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.RankedCube
section _Consolidated_002

/-!
# A binary cube with ranked neighbourhoods

Keep ordinary cube neighbourhoods at every finite-support point. Adjoin dense
layers of points with infinite support, intersecting their cube neighbourhoods
with the tail starting at their own layer. The support condition in `Scheme`
will allow us to cover the points missed by a countable cover of the bottom
layer inside a single countable subcube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The data for adding dense layers to the finite-support subspace of a binary cube. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Coordinates of the cube. -/
  J : Type
  /-- Indices of the additional points. -/
  Z : Type
  /-- The layer of each additional point. -/
  stage : Z → SuccOrdIdx κ
  /-- The coordinates of each additional point. -/
  code : Z → J → Bool
  /-- Distinct indices represent distinct points. -/
  inj : Function.Injective code
  /-- No additional point belongs to the bottom layer. -/
  infinite : ∀ z, {j | code z j = true}.Infinite
  /-- Each layer meets every nonempty cube open. -/
  hits : ∀ V : Set (J → Bool), IsOpen V → V.Nonempty →
    ∀ α, ∃ z, stage z = α ∧ code z ∈ V
  /-- Points whose supports meet a countable set infinitely often together use
  only countably many coordinates. -/
  reflect : ∀ C : Set J, C.Countable → ∃ S : Set J, S.Countable ∧
    ∀ z, ({j | code z j = true} ∩ C).Infinite → {j | code z j = true} ⊆ S
  /-- The number of coordinates. -/
  mk_j : #J = κ
  /-- The number of additional points. -/
  mk_z : #Z = Order.succ κ

variable {κ : Cardinal.{0}}

/-- The bottom layer and all the additional layers, with the ranked topology. -/
structure Point (s : Scheme κ) where
  /-- An ordinary finite-support point or an index for an additional point. -/
  val : BranchCube.finSupp s.J ⊕ s.Z

variable {s : Scheme κ}

/-- The underlying point of the binary cube. -/
def eval (x : Point s) : s.J → Bool :=
  x.val.elim Subtype.val s.code

/-- All finite-support points have rank below every additional layer. -/
def rank (x : Point s) : WithBot (SuccOrdIdx κ) :=
  x.val.elim (fun _ ↦ ⊥) fun z ↦ ↑(s.stage z)

@[simp]
theorem eval_inl (y : BranchCube.finSupp s.J) :
    eval (⟨.inl y⟩ : Point s) = y.val := rfl

@[simp]
theorem eval_inr (z : s.Z) : eval (⟨.inr z⟩ : Point s) = s.code z := rfl

@[simp]
theorem rank_inl (y : BranchCube.finSupp s.J) :
    rank (⟨.inl y⟩ : Point s) = ⊥ := rfl

@[simp]
theorem rank_inr (z : s.Z) : rank (⟨.inr z⟩ : Point s) = ↑(s.stage z) := rfl

/-- The projection to the cube distinguishes points even across the layers. -/
theorem eval_injective : Function.Injective (eval (s := s)) := by
  have hne (y : BranchCube.finSupp s.J) (z : s.Z) : y.val ≠ s.code z := by
    intro h
    exact s.infinite z (h ▸ show {j | y.val j = true}.Finite from y.property)
  rintro ⟨y | z⟩ ⟨y' | z'⟩ h
  · exact congrArg (fun a ↦ (⟨.inl a⟩ : Point s)) (Subtype.ext h)
  · exact (hne y z' h).elim
  · exact (hne y' z h.symm).elim
  · exact congrArg (fun a ↦ (⟨.inr a⟩ : Point s)) (s.inj h)

instance : TopologicalSpace (Point s) where
  IsOpen U :=
    ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

/-- Basic neighbourhoods are the traces of cube opens on tails of layers. -/
theorem isOpen_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (s.J → Bool), IsOpen V ∧ eval x ∈ V ∧
      ∀ y : Point s, rank x ≤ rank y → eval y ∈ V → y ∈ U := Iff.rfl

/-- Cutting any cube open by a tail of layers gives a ranked open set. -/
theorem isOpen_tail_inter (α : WithBot (SuccOrdIdx κ)) {V : Set (s.J → Bool)}
    (hV : IsOpen V) : IsOpen {y : Point s | α ≤ rank y ∧ eval y ∈ V} :=
  isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx.2, fun _ hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

/-- The projection onto cube coordinates is continuous. -/
theorem continuous_eval : Continuous (eval (s := s)) :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

instance : T2Space (Point s) where
  t2 a b hne := by
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation (eval_injective.ne hne)
    exact ⟨eval ⁻¹' U, eval ⁻¹' V, hU.preimage continuous_eval, hV.preimage continuous_eval,
      ha, hb, hdisj.preimage _⟩

end TopologyByExample.Cardinals.RankedCube

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.RankedCubeBounds
section _Consolidated_003

/-!
# Size, density, weight, cellularity and character of the ranked cube

Any two basic neighbourhoods whose cube opens meet also meet in a common
layer. This transfers countable cellularity from the cube, even though
every dense set must meet arbitrarily late layers. The character remains
that of the cube, as witnessed by the all-zero point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}} (s : Scheme κ)

/-- The additional layers already account for the full cardinality. -/
theorem mk_point (hκ : ℵ₀ ≤ κ) : #(Point s) = Order.succ κ := by
  have : Infinite s.J := aleph0_le_mk_iff.mp (hκ.trans_eq s.mk_j.symm)
  let e : Point s ≃ BranchCube.finSupp s.J ⊕ s.Z :=
    ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_sum, lift_id, lift_id, s.mk_z]
  exact Cardinal.add_eq_right (hκ.trans (Order.le_succ κ))
    (((BranchCube.mk_finSupp_le s.J).trans_eq s.mk_j).trans (Order.le_succ κ))

/-- A scheme on infinitely many coordinates gives an infinite space. -/
theorem infinite (hκ : ℵ₀ ≤ κ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp ((hκ.trans (Order.le_succ κ)).trans_eq (mk_point s hκ).symm)

/-- The floored size is the successor of the number of coordinates. -/
theorem card_eq (hκ : ℵ₀ ≤ κ) : card (Point s) = Order.succ κ := by
  have := infinite s hκ
  rw [card_eq_mk, mk_point s hκ]

/-- Replace the bottom rank with any fixed layer when taking upper bounds. -/
private noncomputable def layer (x : Point s) : SuccOrdIdx κ :=
  (rank x).unbotD (ofOrd κ.ord (ord_strictMono (Order.lt_succ κ)))

private theorem rank_le_layer (x : Point s) : rank x ≤ ↑(layer s x) :=
  WithBot.le_coe_unbotD _ _

/-- Every set of at most `κ` points misses a nonempty open tail. -/
theorem density_eq (hκ : ℵ₀ ≤ κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s hκ)) ?_
  by_contra! hlt
  obtain ⟨D, hD, hcard⟩ := exists_dense_mk_le_density (Point s)
  have hsmall : #(layer s '' D) ≤ κ :=
    mk_image_le.trans (hcard.trans (Order.lt_succ_iff.mp hlt))
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hκ hsmall
  obtain ⟨z, hz, _⟩ := s.hits univ isOpen_univ univ_nonempty γ
  obtain ⟨x, hx, hxD⟩ := dense_iff_inter_open.mp hD _
    (isOpen_tail_inter (s := s) γ isOpen_univ)
    ⟨⟨.inr z⟩, by simp [hz]⟩
  exact (not_lt.mpr (WithBot.coe_le_coe.mp (hx.1.trans (rank_le_layer s x))))
    (hγ _ ⟨x, hxD, rfl⟩)

/-- A common layer witnesses every intersection of two underlying cube opens. -/
theorem cellularity_eq : cellularity (Point s) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro U hopen hdisj
  have hchoose : ∀ u : U, ∃ (α : SuccOrdIdx κ) (V : Set (s.J → Bool)),
      IsOpen V ∧ V.Nonempty ∧ ∀ z : s.Z, α ≤ s.stage z → s.code z ∈ V →
        (⟨.inr z⟩ : Point s) ∈ u.val := by
    intro u
    obtain ⟨x, hx⟩ := (hopen u.val u.property).2
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen u.val u.property).1 x hx
    exact ⟨layer s x, V, hV, ⟨eval x, hxV⟩, fun z hz h ↦
      hsub ⟨.inr z⟩ ((rank_le_layer s x).trans (WithBot.coe_le_coe.mpr hz)) h⟩
  choose α V hV hne hsub using hchoose
  have hd (u v : U) (huv : u ≠ v) : Disjoint (V u) (V v) := by
    refine Set.disjoint_left.mpr fun p hp hq ↦ ?_
    obtain ⟨z, hz, hzu, hzv⟩ :=
      s.hits _ ((hV u).inter (hV v)) ⟨p, hp, hq⟩ (max (α u) (α v))
    have h := hdisj u.property v.property (fun h ↦ huv (Subtype.ext h))
    exact Set.disjoint_left.mp h (hsub u z (hz ▸ le_max_left _ _) hzu)
      (hsub v z (hz ▸ le_max_right _ _) hzv)
  have hinj : Function.Injective V := by
    intro u v h
    by_contra huv
    obtain ⟨p, hp⟩ := hne u
    exact Set.disjoint_left.mp (hd u v huv) hp (h ▸ hp)
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  rw [← mk_range_eq V hinj, ← CantorCube.cellularity_eq (#s.J), ← cellularity_homeomorph e]
  refine mk_le_cellularity ?_ ?_
  · rintro _ ⟨u, rfl⟩
    exact ⟨hV u, hne u⟩
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ h
    exact hd u v (fun he ↦ h (congrArg V he))

/-- Intersect a cube local base with the tail at the point. -/
theorem character_le (hκ : ℵ₀ ≤ κ) : character (Point s) ≤ κ := by
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  have hχ : character (s.J → Bool) = κ := by
    rw [character_homeomorph e, s.mk_j, CantorCube.character_eq hκ]
  rw [character_le_iff hκ]
  intro x
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (eval x)
  let f (b : Set (s.J → Bool)) := {y : Point s | rank x ≤ rank y ∧ eval y ∈ b}
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact ⟨isOpen_tail_inter _ (hopen b hb).1, le_rfl, (hopen b hb).2⟩
  · intro U hU hxU
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hb, hbV⟩ := hbase V hV hxV
    exact ⟨f b, ⟨b, hb, rfl⟩, fun y hy ↦ hsub y hy.1 (hbV hy.2)⟩
  · exact hcard.le.trans ((localCharacter_le_character _).trans_eq hχ)

/-- Every local base at zero collectively controls every coordinate. -/
theorem character_eq (hκ : ℵ₀ ≤ κ) : character (Point s) = κ := by
  classical
  refine le_antisymm (character_le s hκ) ?_
  let x : Point s := ⟨.inl ⟨fun _ ↦ false, by simp [BranchCube.finSupp]⟩⟩
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hcyl : ∀ b : B, ∃ F : Finset s.J, ∀ y : Point s,
      (∀ j ∈ F, eval y j = false) → y ∈ b.val := by
    intro b
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen b.val b.property).1 x
      (hopen b.val b.property).2
    obtain ⟨F, t, ht, hF⟩ := isOpen_pi_iff.mp hV (eval x) hxV
    refine ⟨F, fun y hy ↦ hsub y bot_le (hF fun j hj ↦ ?_)⟩
    rw [hy j hj]
    exact (ht j hj).2
  choose F hF using hcyl
  have hcov : (univ : Set s.J) ⊆ ⋃ b : B, (F b : Set s.J) := by
    intro i _
    have hU : IsOpen {y : Point s | eval y i = false} :=
      ((isOpen_discrete ({false} : Set Bool)).preimage
        (continuous_apply i : Continuous fun f : s.J → Bool ↦ f i)).preimage continuous_eval
    obtain ⟨b, hb, hsub⟩ := hbase _ hU rfl
    refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_⟩
    by_contra hi
    let y : Point s := ⟨.inl ⟨fun j ↦ decide (j = i), by simp [BranchCube.finSupp]⟩⟩
    have hy : y ∈ b := hF ⟨b, hb⟩ y fun j hj ↦ by
      have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp [y, hji]
    have hbad : eval y i = false := hsub hy
    simp [y] at hbad
  calc
    κ = #(univ : Set s.J) := by rw [mk_univ, s.mk_j]
    _ ≤ #(⋃ b : B, (F b : Set s.J)) := mk_le_mk_of_subset hcov
    _ ≤ #B * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun b ↦ (lt_aleph0_of_finite _).le))
    _ ≤ character (Point s) * ℵ₀ :=
      mul_le_mul' (hcard.le.trans (localCharacter_le_character x)) le_rfl
    _ = character (Point s) := Cardinal.mul_eq_left (aleph0_le_character _)
      (aleph0_le_character _) aleph0_ne_zero

/-- The lower bound from density coincides with the local-base upper bound. -/
theorem weight_eq (hκ : ℵ₀ ≤ κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s hκ).ge.trans (density_le_weight _))
  rw [card_eq s hκ, character_eq s hκ, max_eq_left (Order.le_succ κ)]

end TopologyByExample.Cardinals.RankedCube

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.RankedCubeLindelof
section _Consolidated_004

/-!
# Lindelöfness of the ranked cube

Use countably many cylinders to cover the finite-support part. Outside them a
point must have infinite support even on the countably many named coordinates.
The reflection hypothesis confines all these remaining points to a countable
subcube. There the cube topology has a countable basis. For each basic set,
a single cover member suffices from the least possible rank onwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}}

/-- A countable subcube remains Lindelöf after refining by the rank tails. -/
theorem isLindelof_supported (s : Scheme κ) {S : Set s.J} (hS : S.Countable) :
    IsLindelof {x : Point s | {j | eval x j = true} ⊆ S} := by
  classical
  let A := {x : Point s | {j | eval x j = true} ⊆ S}
  let res (x : Point s) (j : S) := eval x j.val
  let extend (f : S → Bool) (j : s.J) := if h : j ∈ S then f ⟨j, h⟩ else false
  have hext : Continuous extend := by
    apply continuous_pi
    intro j
    by_cases hj : j ∈ S
    · simpa only [extend, dite_eq_left hj] using (continuous_apply (⟨j, hj⟩ : S) :
        Continuous fun f : S → Bool ↦ f ⟨j, hj⟩)
    · simpa only [extend, dite_eq_right hj] using
        (continuous_const : Continuous fun _ : S → Bool ↦ false)
  have hinv (x : Point s) (hx : x ∈ A) : extend (res x) = eval x := by
    funext j
    by_cases hj : j ∈ S
    · simp [extend, hj, res]
    · have hfalse : eval x j ≠ true := fun h ↦ hj (hx h)
      simp [extend, hj, hfalse]
  have : Countable S := hS.to_subtype
  obtain ⟨B, hB, _, hbase⟩ := exists_countable_basis (S → Bool)
  have : Countable B := hB.to_subtype
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  let R (b : B) : Set (WithBot (SuccOrdIdx κ)) :=
    {a | ∃ i, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val → y ∈ U i}
  have hpick (b : {b : B // (R b).Nonempty}) :
      ∃ i, ∀ a ∈ R b.val, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val.val → y ∈ U i := by
    obtain ⟨i, hi⟩ := WellFounded.min_mem wellFounded_lt (R b.val) b.property
    refine ⟨i, fun a ha y hy hay hby ↦ hi y hy ?_ hby⟩
    exact le_trans (not_lt.mp (WellFounded.not_lt_min wellFounded_lt (R b.val) ha)) hay
  choose pick hpick using hpick
  refine ⟨range pick, countable_range _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hU i) x hi
  have hxext : res x ∈ extend ⁻¹' V := by rwa [mem_preimage, hinv x hx]
  obtain ⟨b, hb, hxb, hbV⟩ := hbase.mem_nhds_iff.mp ((hV.preimage hext).mem_nhds hxext)
  have hR : rank x ∈ R ⟨b, hb⟩ := by
    refine ⟨i, fun y hy hxy hyb ↦ hsub y hxy ?_⟩
    rw [← hinv y hy]
    exact hbV hyb
  let Bx : {b : B // (R b).Nonempty} := ⟨⟨b, hb⟩, rank x, hR⟩
  exact mem_biUnion (mem_range_self Bx) (hpick Bx (rank x) hR x hx le_rfl hxb)

/-- A countable part of any open cover contains all points whose support meets
a certain countable coordinate set in only finitely many points. -/
private theorem cover_finite_trace (s : Scheme κ) {ι : Type} (U : ι → Set (Point s))
    (hU : ∀ i, IsOpen (U i)) (hcov : univ ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ C : Set s.J, C.Countable ∧
      ∀ x : Point s, ({j | eval x j = true} ∩ C).Finite → x ∈ ⋃ i ∈ t, U i := by
  classical
  have hcyl (y : BranchCube.finSupp s.J) :
      ∃ (i : ι) (V : Set (s.J → Bool)), IsOpen V ∧ y.val ∈ V ∧
        ∀ x : Point s, eval x ∈ V → x ∈ U i := by
    let p : Point s := ⟨.inl y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    obtain ⟨V, hV, hy, hsub⟩ := isOpen_iff.mp (hU i) p hi
    exact ⟨i, V, hV, hy, fun x ↦ hsub x bot_le⟩
  choose i V hV hmem hsub using hcyl
  have hcover : BranchCube.finSupp s.J ⊆ ⋃ y, V y :=
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hmem _⟩
  obtain ⟨T, hT, C, hC, hTC⟩ := BranchCube.cover_on_coordinates
    (BranchCube.isSigmaCompact_finSupp s.J).isLindelof V hV hcover
  refine ⟨i '' T, hT.image _, C, hC, ?_⟩
  intro x hx
  let y (j : s.J) := if j ∈ C then eval x j else false
  have hy : y ∈ BranchCube.finSupp s.J := by
    refine hx.subset ?_
    intro j hj
    by_cases hjC : j ∈ C
    · exact ⟨by simpa [y, hjC] using hj, hjC⟩
    · simp [y, hjC] at hj
  have heq : EqOn (eval x) y C := fun j hj ↦ (ite_eq_left hj).symm
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (hTC y hy (eval x) heq)
  exact mem_biUnion (mem_image_of_mem i hp) (hsub p x hxp)

/-- The ranked cube is Lindelöf. -/
theorem lindelof (s : Scheme κ) : LindelofSpace (Point s) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  obtain ⟨t, ht, C, hC, htrace⟩ := cover_finite_trace s U hU hcov
  obtain ⟨S, hS, hreflect⟩ := s.reflect C hC
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_supported s hS).elim_countable_subcover U hU
    (subset_univ _ |>.trans hcov)
  refine ⟨t ∪ r, ht.union hr, ?_⟩
  intro x _
  by_cases hx : ({j | eval x j = true} ∩ C).Finite
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (htrace x hx)
    exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hxi
  · have hxs : {j | eval x j = true} ⊆ S := by
      obtain ⟨y | z⟩ := x
      · exact (hx (y.property.inter_of_left C)).elim
      · exact hreflect z hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hrcov hxs)
    exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hxi

end TopologyByExample.Cardinals.RankedCube

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.RankedCubePaths
section _Consolidated_005

/-!
# Paths with prescribed finite restrictions

Give each finite prescription a fresh root. At each stage add to its positive
coordinates the path from that root determined by the stage. A countable
set of coordinates can see infinitely many nodes of a path only if its
downward closure contains that entire path. Root labels then determine the
finite modifications too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {K A : Type}

private abbrev Coord (K : Type) := K × List K
private abbrev Task (K : Type) := Finset (Coord K) × Finset (Coord K)

private theorem mk_coord [Infinite K] : #(Coord K) = #K := by
  rw [mk_prod, lift_id, lift_id, mk_list_eq_mk, Cardinal.mul_eq_self (aleph0_le_mk K)]

private theorem mk_task [Infinite K] : #(Task K) = #K := by
  rw [mk_prod, lift_id, mk_finset_of_infinite, mk_coord, Cardinal.mul_eq_self (aleph0_le_mk K)]

/-- Choose distinct labels avoiding all the roots mentioned in each prescription. -/
private theorem roots [Infinite K] :
    ∃ r : Task K → K, Function.Injective r ∧ ∀ d, ∀ j ∈ d.1, j.1 ≠ r d := by
  classical
  have he : #(Task K × ℕ) = #K := by
    rw [mk_prod, lift_id, lift_id, mk_task, mk_nat, mul_eq_max (aleph0_le_mk K) le_rfl,
      max_eq_left (aleph0_le_mk K)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have ex (d : Task K) : ∃ n : ℕ, ∀ j ∈ d.1, j.1 ≠ e (d, n) := by
    have hi : (range fun n ↦ e (d, n)).Infinite :=
      infinite_range_of_injective (fun _ _ h ↦ congrArg Prod.snd (e.injective h))
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hi.sdiff (d.1.finite_toSet.image Prod.fst)).nonempty
    exact ⟨n, fun j hj h ↦ hn ⟨j, hj, h⟩⟩
  choose n hn using ex
  exact ⟨fun d ↦ e (d, n d), fun _ _ h ↦ congrArg Prod.fst (e.injective h), hn⟩

private def node (r : K) (f : ℕ → K) (n : ℕ) : Coord K := (r, (List.range n).map f)

private theorem path_inf (r : K) (f : ℕ → K) : (range (node r f)).Infinite := by
  apply infinite_range_of_injective
  intro n m h
  simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) h

private def supp (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) : Set (Coord K) :=
  (z.1.2 : Set (Coord K)) ∪ range (node (r z.1) (f z.2))

private theorem supp_inf (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) :
    (supp r f z).Infinite := (path_inf _ _).mono subset_union_right

private theorem long_node {r : K} {f : ℕ → K} {C : Set (Coord K)}
    (h : (range (node r f) ∩ C).Infinite) (n : ℕ) :
    ∃ m ≥ n, node r f m ∈ C := by
  obtain ⟨_, ⟨⟨m, rfl⟩, hm⟩, hlt⟩ :=
    (h.sdiff ((finite_lt_nat n).image (node r f))).nonempty
  exact ⟨m, le_of_not_gt fun hmn ↦ hlt ⟨m, hmn, rfl⟩, hm⟩

private theorem supp_inj {r : Task K → K} {f : A → ℕ → K} (hr : Function.Injective r)
    (hf : Function.Injective f) : Function.Injective (supp r f) := by
  intro x y h
  have hpath : (range (node (r x.1) (f x.2)) ∩ range (node (r y.1) (f y.2))).Infinite := by
    apply ((path_inf (r x.1) (f x.2)).sdiff y.1.2.finite_toSet).mono
    intro j hj
    refine ⟨hj.1, ?_⟩
    have hy : j ∈ supp r f y := h ▸ (show j ∈ supp r f x from Or.inr hj.1)
    exact Or.resolve_left hy hj.2
  obtain ⟨_, ⟨_, h₁⟩, ⟨_, h₂⟩⟩ := hpath.nonempty
  refine Prod.ext (hr (congrArg Prod.fst (h₁.trans h₂.symm))) (hf ?_)
  funext i
  obtain ⟨m, hm, n, hn⟩ := long_node hpath (i + 1)
  have he : n = m := by simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) hn
  subst n
  have eq := congrArg Prod.snd hn
  simpa [node, List.getElem?_map, List.getElem?_range (show i < m from hm)] using
    congrArg (fun l : List K ↦ l[i]?) eq.symm

private theorem reflect {r : Task K → K} (hr : Function.Injective r) (f : A → ℕ → K)
    (C : Set (Coord K)) (hc : C.Countable) :
    ∃ S : Set (Coord K), S.Countable ∧ ∀ z, (supp r f z ∩ C).Infinite → supp r f z ⊆ S := by
  let P := ⋃ j ∈ C, range (fun n : ℕ ↦ (j.1, j.2.take n))
  let D := r ⁻¹' (Prod.fst '' C)
  let Q := ⋃ d ∈ D, (d.2 : Set (Coord K))
  have hp : P.Countable := hc.biUnion fun _ _ ↦ countable_range _
  have hq : Q.Countable :=
    ((hc.image Prod.fst).preimage hr).biUnion fun d _ ↦ d.2.countable_toSet
  refine ⟨P ∪ Q, hp.union hq, fun z hz ↦ ?_⟩
  have hi : (range (node (r z.1) (f z.2)) ∩ C).Infinite := by
    refine (hz.sdiff z.1.2.finite_toSet).mono fun j hj ↦ ?_
    exact ⟨Or.resolve_left hj.1.1 hj.2, hj.1.2⟩
  rintro j (hj | ⟨n, rfl⟩)
  · obtain ⟨m, _, hm⟩ := long_node hi 0
    exact Or.inr (mem_iUnion₂.mpr ⟨z.1, ⟨_, hm, rfl⟩, hj⟩)
  · obtain ⟨m, hnm, hm⟩ := long_node hi n
    refine Or.inl (mem_iUnion₂.mpr ⟨_, hm, n, ?_⟩)
    dsimp [node]
    rw [← List.map_take, List.take_range, min_eq_left hnm]

/-- At a cardinal with more countable sequences than elements, the corresponding
successor can index the stages of a scheme. -/
theorem exists_scheme {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    Nonempty (Scheme κ) := by
  classical
  have : Infinite κ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  have hle : #(SuccOrdIdx κ) ≤ #(ℕ → κ.out) := by
    simp only [mk_succOrdIdx, mk_arrow, lift_id, mk_out, mk_nat]
    exact Order.succ_le_of_lt h
  obtain ⟨f⟩ := hle
  obtain ⟨r, hr, havoid⟩ := roots (K := κ.out)
  let p := supp r f
  let g (z : Task κ.out × SuccOrdIdx κ) (j : Coord κ.out) := decide (j ∈ p z)
  have hg (z) : {j | g z j = true} = p z := by ext; simp [g]
  refine ⟨{
    J := Coord κ.out
    Z := Task κ.out × SuccOrdIdx κ
    stage := Prod.snd
    code := g
    inj := ?_
    infinite := fun z ↦ by rw [hg]; exact supp_inf _ _ _
    hits := ?_
    reflect := fun C hc ↦ ?_
    mk_j := mk_coord.trans (mk_out _)
    mk_z := ?_
  }⟩
  · intro x y he
    apply supp_inj hr f.injective
    change p x = p y
    rw [← hg, he, hg]
  · intro V hV ⟨x, hx⟩ α
    obtain ⟨F, t, ht, hsub⟩ := isOpen_pi_iff.mp hV x hx
    let d := (F, F.filter (fun j ↦ x j = true))
    refine ⟨(d, α), rfl, hsub fun i hi ↦ ?_⟩
    have hnot : i ∉ range (node (r d) (f α)) := by
      rintro ⟨m, he⟩
      exact havoid d i hi (congrArg Prod.fst he.symm)
    have he : g (d, α) i = x i := by
      simp only [g, p, supp, mem_union, hnot, or_false]
      have hiF : i ∈ F := hi
      simp [d, hiF]
    rw [he]
    exact (ht i hi).2
  · simpa only [hg] using reflect hr f C hc
  · rw [mk_prod, lift_id, lift_id, mk_task, mk_out, mk_succOrdIdx]
    rw [mul_eq_max hκ (hκ.trans (Order.le_succ _)), max_eq_right (Order.le_succ _)]

end TopologyByExample.Cardinals.RankedCube

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.SpacesGchFrontier
section _Consolidated_006

/-!
# Phase 4 Frontier Families for the Classic Six

Three families of spaces for the classification in `CoreCoverage`. The
second family uses independent sets to remove the GCH hypothesis formerly
needed for the partition of the cube.

1. **`SingDenseOnePoint μ` + `IndepTailApex`** (pure ZFC, +11 profiles of Q-II): for any sequence
   `μ : ℕ → Cardinal.{0}` with `ℵ₀ ≤ μ 0` and `∀ n, 2 ^ μ n ≤ μ (n + 1)`, setting
   `κ = Cardinal.sum μ` (e.g. `bethOmega` or `bethOmega2`), builds a `σ`-compact dense subset `K`
   of size `≤ κ` inside `(∀ n, (μ n).out) → Bool ≃ₜ CantorCube (2 ^ κ)`. Adjoining the indicator
   family `E` and `0` gives a Tychonoff ccc Lindelöf space `Y` with `d(Y) = κ`, `card(Y) = 2 ^ κ`,
   and a full `DiscreteWitness`; `IndepTailApex Y` realizes
   `(ℵ₀, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)`.
2. **`BernsteinBetaN`** (pure ZFC, +1 profile of Q-III) and **`BernsteinSigCant κ`** (pure ZFC, +6
   profiles of Q-III): refinements of `Ultrafilter ℕ` and
   `SigmaZero κ × CantorCube (2 ^ κ)` splitting the remainder into a dispersed discrete witness `E`
   and a base-topology set `Z` hitting every large closed subset, yielding `L ≤ 2 ^ κ` and, via
   `IndepTailApex`, `(ℵ₀, κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ))`.
3. **`FirstCountableCMaxL`** (GCH, +1 profile of Q-IV): the elementary `T₂` space `ω₁ ⊕ ω₂`
   built from a CH-universal pairing `N : [ω₁]^2 → ℕ` and a GCH-undominated compatible family
   `g : ω₂ → (ω₁ → ℕ)`, realizing `(2 ^ 𝔠, 2 ^ 𝔠, 2 ^ 𝔠, 𝔠, ℵ₀, 2 ^ 𝔠)`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal Topology

namespace TopologyByExample.Cardinals

/-! ### Part 1: Singular Strong-Limit `σ`-Compact Dense Subspace (`SingDenseOnePoint`) -/

/-- A strong-limit Beth sequence starting from an infinite cardinal `κ₀`. -/
noncomputable def bethSeqFrom (κ₀ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => κ₀
  | n + 1 => (2 : Cardinal.{0}) ^ bethSeqFrom κ₀ n

theorem bethSeqFrom_step (κ₀ : Cardinal.{0}) (n : ℕ) :
    (2 : Cardinal.{0}) ^ bethSeqFrom κ₀ n ≤ bethSeqFrom κ₀ (n + 1) := le_rfl

/-- Second singular strong limit `ℶ_{ω·2}` strictly above `2 ^ (2 ^ bethOmega)`. -/
noncomputable def bethOmega2 : Cardinal.{0} :=
  Cardinal.sum (bethSeqFrom ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)))

theorem two_pow_two_pow_bethOmega_lt_bethOmega2 :
    (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega) < bethOmega2 := by
  let κ₀ := (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ bethOmega)
  calc
    κ₀ < (2 : Cardinal.{0}) ^ κ₀ := Cardinal.cantor κ₀
    _ = bethSeqFrom κ₀ 1 := rfl
    _ ≤ Cardinal.sum (bethSeqFrom κ₀) := Cardinal.le_sum (bethSeqFrom κ₀) 1

/-- Index type `∀ n : ℕ, (μ n).out` of cardinality `2 ^ (Cardinal.sum μ)` in pure ZFC. -/
abbrev SingIdx (μ : ℕ → Cardinal.{0}) : Type :=
  ∀ n : ℕ, (μ n).out

theorem sing_strictMono {μ : ℕ → Cardinal.{0}} (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    StrictMono μ :=
  strictMono_nat_of_lt_succ fun n ↦ lt_of_lt_of_le (Cardinal.cantor (μ n)) (hstep n)

theorem sing_aleph0_le {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    (ℵ₀ : Cardinal.{0}) ≤ μ n :=
  h0.trans ((sing_strictMono hstep).monotone (Nat.zero_le n))

theorem sing_aleph0_le_sum {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0) :
    (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ :=
  h0.trans (Cardinal.le_sum μ 0)

theorem sing_lt_sum {μ : ℕ → Cardinal.{0}} (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1))
    (n : ℕ) : μ n < Cardinal.sum μ :=
  lt_of_lt_of_le ((sing_strictMono hstep) (Nat.lt_succ_self n)) (Cardinal.le_sum μ (n + 1))

theorem sing_exists_lt_of_lt_sum {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    {ν : Cardinal.{0}} (hν : ν < Cardinal.sum μ) : ∃ n : ℕ, ν < μ n := by
  by_contra hall
  push Not at hall
  have hle : Cardinal.sum μ ≤ max (ℵ₀ : Cardinal.{0}) ν := by
    calc
      Cardinal.sum μ ≤ Cardinal.sum (fun _ : ℕ ↦ max (ℵ₀ : Cardinal.{0}) ν) :=
        Cardinal.sum_le_sum _ _ fun n ↦ (hall n).trans (le_max_right _ _)
      _ = #ℕ * max (ℵ₀ : Cardinal.{0}) ν := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = max (ℵ₀ : Cardinal.{0}) ν := by
        rw [Cardinal.mk_nat, Cardinal.mul_eq_max le_rfl (le_max_left _ _),
          max_eq_right (le_max_left _ _)]
  have h0le : (ℵ₀ : Cardinal.{0}) ≤ ν := h0.trans (hall 0)
  rw [max_eq_right h0le] at hle
  exact not_le.mpr hν hle

theorem mk_singIdx {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    #(SingIdx μ) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  refine le_antisymm ?_ ?_
  · calc
      #(SingIdx μ) = Cardinal.prod (fun n : ℕ ↦ #(μ n).out) := Cardinal.mk_pi _
      _ = Cardinal.prod μ := by simp_rw [Cardinal.mk_out]
      _ ≤ Cardinal.prod (fun _ : ℕ ↦ Cardinal.sum μ) :=
        Cardinal.prod_le_prod _ _ fun n ↦ Cardinal.le_sum μ n
      _ = (Cardinal.sum μ) ^ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      _ ≤ ((2 : Cardinal.{0}) ^ Cardinal.sum μ) ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_right (Cardinal.cantor _).le
      _ = (2 : Cardinal.{0}) ^ (Cardinal.sum μ * (ℵ₀ : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [Cardinal.mul_eq_max hκ le_rfl, max_eq_left hκ]
  · have hshift : Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) ≤ #(SingIdx μ) := by
      have hne0 : Nonempty (μ 0).out := by
        rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]
        exact (lt_of_lt_of_le Cardinal.aleph0_pos h0).ne'
      obtain ⟨z₀⟩ := hne0
      let emb : (∀ n : ℕ, (μ (n + 1)).out) → SingIdx μ := fun f n ↦
        match n with
        | 0 => z₀
        | m + 1 => f m
      have hinj : Injective emb := by
        intro f g h; funext m
        exact congrFun h (m + 1)
      have hmk : #(∀ n : ℕ, (μ (n + 1)).out) = Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) := by
        rw [Cardinal.mk_pi]; simp_rw [Cardinal.mk_out]
      rw [← hmk]
      exact Cardinal.mk_le_of_injective hinj
    calc
      (2 : Cardinal.{0}) ^ Cardinal.sum μ = Cardinal.prod (fun n : ℕ ↦ (2 : Cardinal.{0}) ^ μ n) :=
        Cardinal.power_sum _ _
      _ ≤ Cardinal.prod (fun n : ℕ ↦ μ (n + 1)) := Cardinal.prod_le_prod _ _ hstep
      _ ≤ #(SingIdx μ) := hshift

/-- Chosen injection from length-`n` prefixes `∀ k : Fin n, (μ k.val).out` into `(μ n).out`. -/
noncomputable def singPrefEmb {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    (∀ k : Fin n, (μ k.val).out) ↪ (μ n).out := by
  have hle : #(∀ k : Fin n, (μ k.val).out) ≤ #(μ n).out := by
    rw [Cardinal.mk_out]
    cases n with
    | zero =>
      rw [Cardinal.mk_eq_one]
      exact one_le_aleph0.trans h0
    | succ m =>
      rw [Cardinal.mk_pi]
      have hμm : (ℵ₀ : Cardinal.{0}) ≤ μ m := sing_aleph0_le h0 hstep m
      have hpow : (μ m) ^ ((m + 1 : ℕ) : Cardinal.{0}) ≤ μ m := by
        clear hstep h0
        induction (m + 1) with
        | zero => simp [one_le_aleph0.trans hμm]
        | succ k ih =>
          rw [Nat.cast_add, Nat.cast_one, Cardinal.power_add, Cardinal.power_one]
          exact (mul_le_mul' ih le_rfl).trans (Cardinal.mul_eq_self hμm).le
      calc
        Cardinal.prod (fun k : Fin (m + 1) ↦ #(μ k.val).out)
            = Cardinal.prod (fun k : Fin (m + 1) ↦ μ k.val) := by simp_rw [Cardinal.mk_out]
        _ ≤ Cardinal.prod (fun _ : Fin (m + 1) ↦ μ m) :=
          Cardinal.prod_le_prod _ _ fun k ↦
            (sing_strictMono hstep).monotone (Nat.lt_succ_iff.mp k.isLt)
        _ = (μ m) ^ ((m + 1 : ℕ) : Cardinal.{0}) := by
          rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_fintype,
            Fintype.card_fin]
        _ ≤ μ m := hpow
        _ ≤ μ (m + 1) := (Cardinal.cantor (μ m)).le.trans (hstep m)
  exact (Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hle)).some

/-- Continuous map `CantorCube (μ n) → (SingIdx μ → Bool)` evaluating along length-`n` prefixes. -/
noncomputable def singPhi {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    CantorCube (μ n) → (SingIdx μ → Bool) :=
  fun f α ↦ f (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val))

theorem continuous_singPhi {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) (n : ℕ) :
    Continuous (singPhi h0 hstep n) :=
  continuous_pi fun α ↦
    (continuous_apply (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val)) :
      Continuous fun f : CantorCube (μ n) ↦
        f (singPrefEmb h0 hstep n (fun k : Fin n ↦ α k.val)))

/-- The `σ`-compact dense subset `K = ⋃ n, range (singPhi n)` of `SingIdx μ → Bool`. -/
noncomputable def singCompactDense {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) : Set (SingIdx μ → Bool) :=
  ⋃ n : ℕ, range (singPhi h0 hstep n)

theorem singCompactDense_dense {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    Dense (singCompactDense h0 hstep) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  -- Choose `N` larger than the first point of disagreement for every pair of distinct `α, β ∈ F`.
  let diffIdx : (SingIdx μ × SingIdx μ) → ℕ := fun p ↦
    if h : ∃ k : ℕ, p.1 k ≠ p.2 k then h.choose + 1 else 0
  let N : ℕ := (F ×ˢ F).sup diffIdx
  let pref : SingIdx μ → (μ N).out := fun α ↦ singPrefEmb h0 hstep N (fun k : Fin N ↦ α k.val)
  have hpref_inj : Set.InjOn pref F := by
    intro α hα β hβ hEq
    by_contra hne
    have hex : ∃ k : ℕ, α k ≠ β k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    have hlt : hex.choose < N := by
      have hle : diffIdx (α, β) ≤ N :=
        Finset.le_sup (f := diffIdx) (Finset.mem_product.mpr ⟨hα, hβ⟩)
      have hdiff : diffIdx (α, β) = hex.choose + 1 := by
        simp only [diffIdx, dite_eq_left hex]
      omega
    have hfunEq := (singPrefEmb h0 hstep N).injective hEq
    have hk := congrFun hfunEq ⟨hex.choose, hlt⟩
    exact hex.choose_spec hk
  let g : CantorCube (μ N) := fun i ↦
    if h : ∃ α ∈ F, pref α = i then f₀ h.choose else false
  refine ⟨singPhi h0 hstep N g, hFsub fun α hα ↦ ?_,
    mem_iUnion.mpr ⟨N, ⟨g, rfl⟩⟩⟩
  have hex : ∃ β ∈ F, pref β = pref α := ⟨α, hα, rfl⟩
  have hval : singPhi h0 hstep N g α = f₀ α := by
    change (if h : ∃ β ∈ F, pref β = pref α then f₀ h.choose else false) = f₀ α
    rw [dite_eq_left hex]
    have hEq : hex.choose = α := hpref_inj hex.choose_spec.1 hα hex.choose_spec.2
    rw [hEq]
  rw [hval]
  exact (ht α hα).2

theorem singCompactDense_mk_le {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    #(singCompactDense h0 hstep) ≤ Cardinal.sum μ := by
  calc
    #(singCompactDense h0 hstep)
        ≤ Cardinal.sum (fun n : ℕ ↦ #(range (singPhi h0 hstep n))) := Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun n : ℕ ↦ #(CantorCube (μ n))) :=
      Cardinal.sum_le_sum _ _ fun _ ↦ Cardinal.mk_range_le
    _ = Cardinal.sum (fun n : ℕ ↦ (2 : Cardinal.{0}) ^ μ n) := by
      congr 1; funext n
      have : Infinite (CantorCube (μ n)) := CantorCube.infinite (sing_aleph0_le h0 hstep n)
      rw [← card_eq_mk, CantorCube.card_eq (sing_aleph0_le h0 hstep n)]
    _ ≤ Cardinal.sum (fun n : ℕ ↦ μ (n + 1)) := Cardinal.sum_le_sum _ _ hstep
    _ ≤ Cardinal.sum μ := by
      let emb : (Σ n : ℕ, (μ (n + 1)).out) → (Σ n : ℕ, (μ n).out) := fun p ↦ ⟨p.1 + 1, p.2⟩
      have hinj : Injective emb := by
        rintro ⟨n₁, x₁⟩ ⟨n₂, x₂⟩ h
        have hn : n₁ = n₂ := Nat.succ.inj (congrArg Sigma.fst h)
        subst hn
        exact Sigma.ext rfl (eq_of_heq (Sigma.ext_iff.mp h).2 ▸ HEq.rfl)
      have h1 : Cardinal.sum (fun n : ℕ ↦ μ (n + 1)) = #(Σ n : ℕ, (μ (n + 1)).out) := by
        rw [Cardinal.mk_sigma]; simp_rw [Cardinal.mk_out]
      have h2 : Cardinal.sum μ = #(Σ n : ℕ, (μ n).out) := by
        rw [Cardinal.mk_sigma]; simp_rw [Cardinal.mk_out]
      rw [h1, h2]
      exact Cardinal.mk_le_of_injective hinj

/-- Single-coordinate indicator in `SingIdx μ → Bool`. -/
noncomputable def singInd {μ : ℕ → Cardinal.{0}} (α : SingIdx μ) : SingIdx μ → Bool :=
  fun β ↦ @decide (β = α) (Classical.propDecidable _)

theorem singInd_injective {μ : ℕ → Cardinal.{0}} : Injective (singInd (μ := μ)) := by
  intro α β h
  have h1 := congrFun h α
  have htrue : @decide (α = α) (Classical.propDecidable _) = true :=
    @decide_eq_true _ (Classical.propDecidable _) rfl
  exact @of_decide_eq_true _ (Classical.propDecidable _) (h1.symm.trans htrue)

/-- Subspace `K ∪ {e_α : α ∈ SingIdx μ} ∪ {0}` of `SingIdx μ → Bool`. It is Tychonoff (`T₂`),
ccc, Lindelöf (`L = ℵ₀`), has density `Cardinal.sum μ`, cardinality `2 ^ (Cardinal.sum μ)`, and a
full-cardinality discrete witness. -/
def SingDenseOnePoint {μ : ℕ → Cardinal.{0}} (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) : Type :=
  {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}}

namespace SingDenseOnePoint

variable {μ : ℕ → Cardinal.{0}} {h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0}
  {hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)}

instance : TopologicalSpace (SingDenseOnePoint h0 hstep) :=
  inferInstanceAs (TopologicalSpace
    {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}})

instance : T2Space (SingDenseOnePoint h0 hstep) :=
  inferInstanceAs (T2Space
    {g : SingIdx μ → Bool // g ∈ singCompactDense h0 hstep ∪ range singInd ∪ {fun _ ↦ false}})

/-- Homeomorphism `(SingIdx μ → Bool) ≃ₜ CantorCube (2 ^ Cardinal.sum μ)`. -/
noncomputable def piHomeomorph (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0)
    (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    (SingIdx μ → Bool) ≃ₜ CantorCube ((2 : Cardinal.{0}) ^ Cardinal.sum μ) := by
  have e : SingIdx μ ≃ ((2 : Cardinal.{0}) ^ Cardinal.sum μ).out := by
    apply Nonempty.some
    rw [← Cardinal.eq, mk_singIdx h0 hstep, Cardinal.mk_out]
  exact Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e

theorem dense_carrier :
    Dense (singCompactDense h0 hstep ∪ range (singInd (μ := μ)) ∪ {fun _ ↦ false}) :=
  (singCompactDense_dense h0 hstep).mono (subset_union_left.trans subset_union_left)

theorem infinite : Infinite (SingDenseOnePoint h0 hstep) := by
  have : Infinite (SingIdx μ) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_singIdx h0 hstep]
    exact (sing_aleph0_le_sum h0).trans (Cardinal.cantor _).le
  exact Infinite.of_injective
    (fun α : SingIdx μ ↦ (⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : SingDenseOnePoint h0 hstep))
    fun _ _ h ↦ singInd_injective (congrArg Subtype.val h)

theorem card_eq : card (SingDenseOnePoint h0 hstep) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
  have : Infinite (SingDenseOnePoint h0 hstep) := infinite
  rw [card_eq_mk]
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ Cardinal.sum μ :=
    hκ.trans (Cardinal.cantor _).le
  have hsing : #({fun _ : SingIdx μ ↦ false} : Set (SingIdx μ → Bool)) = 1 :=
    Cardinal.mk_singleton _
  refine le_antisymm ?_ ?_
  · calc
      #(SingDenseOnePoint h0 hstep)
          ≤ #(singCompactDense h0 hstep ∪ range (singInd (μ := μ)) : Set _) +
              #({fun _ : SingIdx μ ↦ false} : Set (SingIdx μ → Bool)) :=
        Cardinal.mk_union_le _ _
      _ ≤ (#(singCompactDense h0 hstep) + #(range (singInd (μ := μ)))) + 1 := by
        rw [hsing]; exact add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (Cardinal.sum μ + (2 : Cardinal.{0}) ^ Cardinal.sum μ) + 1 := by
        refine add_le_add (add_le_add (singCompactDense_mk_le h0 hstep) ?_) le_rfl
        exact Cardinal.mk_range_le.trans (mk_singIdx h0 hstep).le
      _ = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [Cardinal.add_eq_max hκ, max_eq_right (Cardinal.cantor _).le,
          Cardinal.add_eq_max h2κ, max_eq_left (one_le_aleph0.trans h2κ)]
  · have hinj : Injective (fun α : SingIdx μ ↦
        (⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ : SingDenseOnePoint h0 hstep)) :=
      fun _ _ h ↦ singInd_injective (congrArg Subtype.val h)
    exact (mk_singIdx h0 hstep).symm.le.trans (Cardinal.mk_le_of_injective hinj)

theorem cellularity_eq : cellularity (SingDenseOnePoint h0 hstep) = (ℵ₀ : Cardinal.{0}) := by
  change cellularity
    ((singCompactDense h0 hstep ∪ range (singInd (μ := μ)) ∪ {fun _ ↦ false}) :
      Set (SingIdx μ → Bool)) = ℵ₀
  rw [cellularity_dense_subtype (dense_carrier (h0 := h0) (hstep := hstep)),
    cellularity_homeomorph (piHomeomorph h0 hstep), CantorCube.cellularity_eq]

theorem lindelofDegree_eq :
    lindelofDegree (SingDenseOnePoint h0 hstep) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_lindelofDegree _)
  rw [lindelofDegree_le_iff le_rfl]
  intro 𝒰 h𝒰open h𝒰cov
  -- 1. Cover `0` and all but finitely many `e_α` by one `U₀ ∈ 𝒰`.
  let z0 : SingDenseOnePoint h0 hstep := ⟨fun _ ↦ false, Or.inr rfl⟩
  rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ z0) with ⟨U₀, hU₀𝒰, hz0⟩
  rcases isOpen_induced_iff.mp (h𝒰open U₀ hU₀𝒰) with ⟨V₀, hV₀open, hV₀eq⟩
  have hz0V : (fun _ : SingIdx μ ↦ false) ∈ V₀ := by rw [← hV₀eq] at hz0; exact hz0
  obtain ⟨F, t, ht, hFsub⟩ := isOpen_pi_iff.mp hV₀open (fun _ ↦ false) hz0V
  -- Pick one cover element for each `α ∈ F`.
  choose covF hcovF𝒰 hcovFmem using fun α : F ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨singInd α.val, Or.inl (Or.inr ⟨α.val, rfl⟩)⟩ :
      SingDenseOnePoint h0 hstep))
  -- 2. For each `n : ℕ`, `K_n = range (singPhi n)` is compact inside `SingDenseOnePoint`,
  --    so covered by a finite subfamily `𝒢 n ⊆ 𝒰`.
  have hcomp_cov : ∀ n : ℕ, ∃ 𝒢 : Finset (Set (SingDenseOnePoint h0 hstep)),
      (∀ U ∈ 𝒢, U ∈ 𝒰) ∧
        ∀ f : CantorCube (μ n),
          (⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩ :
            SingDenseOnePoint h0 hstep) ∈ ⋃ U ∈ 𝒢, U := by
    intro n
    let ψ : CantorCube (μ n) → SingDenseOnePoint h0 hstep := fun f ↦
      ⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩
    have hψcont : Continuous ψ := (continuous_singPhi h0 hstep n).subtype_mk _
    have hcomp : IsCompact (range ψ) := isCompact_range hψcont
    have hsub : range ψ ⊆ ⋃ U : 𝒰, U.val := fun x _ ↦ by
      rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ x) with ⟨U, hU𝒰, hxU⟩
      exact mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, hxU⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun U : 𝒰 ↦ U.val)
      (fun U ↦ h𝒰open U.val U.property) hsub
    classical
    refine ⟨t.image Subtype.val, ?_, fun f ↦ ?_⟩
    · intro U hU
      rcases Finset.mem_image.mp hU with ⟨u, _, rfl⟩; exact u.property
    · have hmem := ht ⟨f, rfl⟩
      rcases mem_iUnion₂.mp hmem with ⟨u, hu, hfu⟩
      exact mem_iUnion₂.mpr ⟨u.val, Finset.mem_image_of_mem _ hu, hfu⟩
  choose 𝒢 h𝒢𝒰 h𝒢cov using hcomp_cov
  let 𝒱 : Set (Set (SingDenseOnePoint h0 hstep)) :=
    insert U₀ (range covF ∪ ⋃ n : ℕ, (𝒢 n : Set (Set (SingDenseOnePoint h0 hstep))))
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro U (rfl | hU)
    · exact hU₀𝒰
    · rcases hU with ⟨α, rfl⟩ | hU
      · exact hcovF𝒰 α
      · rcases mem_iUnion.mp hU with ⟨n, hn⟩
        exact h𝒢𝒰 n U hn
  · have h1 : #(range covF) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.mk_range_le.trans (Cardinal.lt_aleph0_of_finite _).le
    let U𝒢 : Set (Set (SingDenseOnePoint h0 hstep)) :=
      ⋃ n : ℕ, (𝒢 n : Set (Set (SingDenseOnePoint h0 hstep)))
    have h2 : #U𝒢 ≤ (ℵ₀ : Cardinal.{0}) := by
      calc
        #U𝒢 ≤ Cardinal.sum (fun n : ℕ ↦ #(𝒢 n : Set (Set (SingDenseOnePoint h0 hstep)))) :=
          Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (Cardinal.lt_aleph0_of_finite _).le
        _ = #ℕ * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = ℵ₀ := by rw [Cardinal.mk_nat, Cardinal.mul_eq_self le_rfl]
    calc
      #𝒱 ≤ #(range covF ∪ U𝒢 : Set (Set (SingDenseOnePoint h0 hstep))) + 1 :=
        Cardinal.mk_insert_le
      _ ≤ (#(range covF) + #U𝒢) + 1 := add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (ℵ₀ + ℵ₀) + 1 := add_le_add (add_le_add h1 h2) le_rfl
      _ = ℵ₀ := by
        rw [Cardinal.add_eq_max le_rfl, max_self, Cardinal.add_eq_max le_rfl,
          max_eq_left one_le_aleph0]
  · ext x; simp only [mem_sUnion, mem_univ, iff_true]
    rcases x.property with (hxK | ⟨α, hα⟩) | hx0
    · rcases mem_iUnion.mp hxK with ⟨n, f, hf⟩
      rcases mem_iUnion₂.mp (h𝒢cov n f) with ⟨U, hU𝒢, hfU⟩
      have hxEq : x = ⟨singPhi h0 hstep n f, Or.inl (Or.inl (mem_iUnion.mpr ⟨n, ⟨f, rfl⟩⟩))⟩ :=
        Subtype.ext hf.symm
      exact ⟨U, Or.inr (Or.inr (mem_iUnion.mpr ⟨n, hU𝒢⟩)), hxEq ▸ hfU⟩
    · by_cases hαF : α ∈ F
      · have hxEq : x = ⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩ := Subtype.ext hα.symm
        exact ⟨covF ⟨α, hαF⟩, Or.inr (Or.inl ⟨⟨α, hαF⟩, rfl⟩), hxEq ▸ hcovFmem ⟨α, hαF⟩⟩
      · refine ⟨U₀, mem_insert _ _, ?_⟩
        rw [← hV₀eq]
        refine hFsub fun β hβF ↦ ?_
        have hβα : β ≠ α := fun h ↦ hαF (h ▸ hβF)
        have hval : x.val β = false := by
          rw [← hα]
          exact @decide_eq_false _ (Classical.propDecidable _) hβα
        rw [hval]
        exact (ht β hβF).2
    · have hxEq : x = z0 := Subtype.ext hx0
      exact ⟨U₀, mem_insert _ _, hxEq ▸ hz0⟩

theorem density_eq : density (SingDenseOnePoint h0 hstep) = Cardinal.sum μ := by
  have hκ : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.sum μ := sing_aleph0_le_sum h0
  refine le_antisymm ?_ ?_
  · let K : Set (SingDenseOnePoint h0 hstep) := {x | x.val ∈ singCompactDense h0 hstep}
    have hKdense : Dense K := by
      rw [dense_iff_inter_open]
      intro U hU ⟨x, hxU⟩
      rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
      obtain ⟨k, hkV, hkK⟩ :=
        dense_iff_inter_open.mp (singCompactDense_dense h0 hstep) V hV ⟨x.val, hxU⟩
      exact ⟨⟨k, Or.inl (Or.inl hkK)⟩, hkV, hkK⟩
    have hKmk : #K ≤ Cardinal.sum μ := by
      let φ : K → singCompactDense h0 hstep := fun x ↦ ⟨x.val.val, x.property⟩
      have hinj : Injective φ := fun x₁ x₂ h ↦ by
        have h' : x₁.val.val = x₂.val.val :=
          congrArg (Subtype.val : singCompactDense h0 hstep → _) h
        exact Subtype.ext (Subtype.ext h')
      exact (Cardinal.mk_le_of_injective hinj).trans (singCompactDense_mk_le h0 hstep)
    exact (density_le_of_dense hKdense).trans (max_le hκ hKmk)
  · -- Lower bound: `2 ^ κ = w(CantorCube (2 ^ κ)) ≤ 2 ^ d(SingDenseOnePoint)`!
    have hd_pi : density (SingIdx μ → Bool) ≤ density (SingDenseOnePoint h0 hstep) := by
      obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (SingDenseOnePoint h0 hstep)
      have hD' : Dense ((Subtype.val : SingDenseOnePoint h0 hstep → SingIdx μ → Bool) '' D) := by
        rw [dense_iff_inter_open]
        intro V hV hVne
        obtain ⟨k, hkV, hkK⟩ :=
          dense_iff_inter_open.mp (singCompactDense_dense h0 hstep) V hV hVne
        obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp hD (Subtype.val ⁻¹' V)
          (hV.preimage continuous_subtypeVal) ⟨⟨k, Or.inl (Or.inl hkK)⟩, hkV⟩
        exact ⟨d.val, hdV, ⟨d, hdD, rfl⟩⟩
      exact (density_le_of_dense hD').trans
        (max_le (aleph0_le_density _) (Cardinal.mk_image_le.trans hDcard))
    have h2κ_le : (2 : Cardinal.{0}) ^ Cardinal.sum μ ≤
        (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) := by
      have hw : weight (SingIdx μ → Bool) = (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
        rw [weight_homeomorph (piHomeomorph h0 hstep),
          CantorCube.weight_eq (hκ.trans (Cardinal.cantor _).le)]
      calc
        (2 : Cardinal.{0}) ^ Cardinal.sum μ = weight (SingIdx μ → Bool) := hw.symm
        _ ≤ (2 : Cardinal.{0}) ^ density (SingIdx μ → Bool) := weight_le_two_pow_density _
        _ ≤ (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) :=
          Cardinal.power_le_power_left (by norm_num) hd_pi
    by_contra hlt
    push Not at hlt
    obtain ⟨n, hn⟩ := sing_exists_lt_of_lt_sum h0 hlt
    have hbad : (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep) <
        (2 : Cardinal.{0}) ^ Cardinal.sum μ := by
      calc
        (2 : Cardinal.{0}) ^ density (SingDenseOnePoint h0 hstep)
            ≤ (2 : Cardinal.{0}) ^ μ n := Cardinal.power_le_power_left (by norm_num) hn.le
        _ ≤ μ (n + 1) := hstep n
        _ < Cardinal.sum μ := sing_lt_sum hstep (n + 1)
        _ < (2 : Cardinal.{0}) ^ Cardinal.sum μ := Cardinal.cantor _
    exact not_le.mpr hbad h2κ_le

/-- Full-cardinality discrete witness on `SingDenseOnePoint h0 hstep` via `range singInd`. -/
noncomputable def discreteWitness : DiscreteWitness (SingDenseOnePoint h0 hstep) where
  idx := SingIdx μ
  mk_idx_eq := by
    have : Infinite (SingDenseOnePoint h0 hstep) := infinite
    rw [mk_singIdx h0 hstep, ← card_eq_mk (X := SingDenseOnePoint h0 hstep), card_eq]
  infinite := infinite
  pt α := ⟨singInd α, Or.inl (Or.inr ⟨α, rfl⟩)⟩
  openSet α := {x : SingDenseOnePoint h0 hstep | x.val α = true}
  isOpen_openSet α :=
    isOpen_induced_iff.mpr ⟨{g : SingIdx μ → Bool | g α = true},
      IsOpen.preimage (continuous_apply α : Continuous fun g : SingIdx μ → Bool ↦ g α)
        (isOpen_discrete ({true} : Set Bool)), rfl⟩
  mem_openSet_iff α β := by
    change @decide (β = α) (Classical.propDecidable _) = true ↔ α = β
    classical
    simp [eq_comm]

end SingDenseOnePoint

/-- Exact pure-ZFC Classic Six vector of `IndepTailApex (SingDenseOnePoint h0 hstep)`:
`(ℵ₀, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ κ)` at `κ = Cardinal.sum μ`. -/
theorem classicSixVec_indepTailApex_singDenseOnePoint {μ : ℕ → Cardinal.{0}}
    (h0 : (ℵ₀ : Cardinal.{0}) ≤ μ 0) (hstep : ∀ n, (2 : Cardinal.{0}) ^ μ n ≤ μ (n + 1)) :
    classicSixVec (IndepTailApex (SingDenseOnePoint h0 hstep)
        (SingDenseOnePoint.discreteWitness (h0 := h0) (hstep := hstep))) =
      ![(ℵ₀ : Cardinal.{0}), Cardinal.sum μ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Cardinal.sum μ), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Cardinal.sum μ),
        (2 : Cardinal.{0}) ^ Cardinal.sum μ] := by
  rw [classicSixVec_indepTailApex]
  ext i; fin_cases i <;>
    simp [SingDenseOnePoint.cellularity_eq, SingDenseOnePoint.density_eq,
      SingDenseOnePoint.lindelofDegree_eq, SingDenseOnePoint.card_eq]

/-! ### Part 2: Bernstein-Partitioned `βℕ` and `SigmaZero κ × CantorCube (2 ^ κ)` -/

/-- From `#α ≤ #β` with `Nonempty α`, obtain a surjection `β → α`. -/
theorem exists_surj_of_le_mk {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  classical
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr h)
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- General Bernstein-splitting lemma: given an infinite type `X` of cardinality `λ`, a small
subset `D ⊆ X` (`#D < λ`), and a family `𝒦 : λ.ord.ToType → Set X` of subsets each of cardinality
`λ`, there exist disjoint `E, Z ⊆ X \ D` with `#E = λ` such that `Z` meets every `𝒦 α`. -/
theorem exists_bernstein_split {X : Type} {lam : Cardinal.{0}} (hlam : (ℵ₀ : Cardinal.{0}) ≤ lam)
    {D : Set X} (hD : #D < lam) (𝒦 : lam.ord.ToType → Set X) (h𝒦 : ∀ α, #(𝒦 α) = lam) :
    ∃ E Z : Set X, Disjoint E D ∧ Disjoint Z D ∧ Disjoint E Z ∧
      #E = lam ∧ ∀ α, (Z ∩ 𝒦 α).Nonempty := by
  classical
  let Λ := lam.ord.ToType
  have hIio_lt : ∀ α : Λ, #(Set.Iio α) < lam := fun α ↦ by
    let e : Set.Iio lam.ord ≃o Λ := Ordinal.ToType.mk
    let a : Ordinal.{0} := (e.symm α).val
    have hlt : a < lam.ord := (e.symm α).property
    have hmk : Cardinal.lift.{1} #(Set.Iio α) = Cardinal.lift.{1} a.card := by
      have h1 : Cardinal.lift.{1} #(Set.Iio α) = #(Set.Iio a) := by
        rw [← Cardinal.mk_uLift]
        refine Cardinal.mk_congr
          { toFun := fun x ↦ ⟨(e.symm x.down.val).val, e.symm.strictMono x.down.property⟩
            invFun := fun y ↦ ULift.up ⟨e ⟨y.val, y.property.trans hlt⟩, by
              have : (⟨y.val, y.property.trans hlt⟩ : Set.Iio lam.ord) < e.symm α := y.property
              simpa using e.strictMono this⟩
            left_inv := fun x ↦ by apply ULift.ext; apply Subtype.ext; simp
            right_inv := fun y ↦ by apply Subtype.ext; simp }
      rw [h1, Ordinal.cardinalMk_Iio]
    rw [Cardinal.lift_inj.mp hmk]
    exact Cardinal.lt_ord.mp hlt
  -- At stage `α`, pick two distinct points `(e, z)` from `𝒦 α \ (D ∪ previous)`.
  have htwo : ∀ (α : Λ) (prev : Set X), #prev < lam →
      ∃ p : X × X, p.1 ∈ 𝒦 α ∧ p.2 ∈ 𝒦 α ∧ p.1 ≠ p.2 ∧ p.1 ∉ D ∪ prev ∧ p.2 ∉ D ∪ prev := by
    intro α prev hprev
    have hbad_lt : #(D ∪ prev : Set X) < lam := by
      calc
        #(D ∪ prev : Set X) ≤ #D + #prev := Cardinal.mk_union_le _ _
        _ < lam := Cardinal.add_lt_of_lt hlam hD hprev
    have hrem : (𝒦 α \ (D ∪ prev)).Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have : Finite (𝒦 α \ (D ∪ prev) : Set X) := hfin.to_subtype
      have hsub : 𝒦 α ⊆ (𝒦 α \ (D ∪ prev)) ∪ (D ∪ prev) := fun x hx ↦ by
        by_cases h : x ∈ D ∪ prev
        · exact Or.inr h
        · exact Or.inl ⟨hx, h⟩
      have hlt' : #(𝒦 α) < lam := by
        calc
          #(𝒦 α) ≤ #((𝒦 α \ (D ∪ prev)) ∪ (D ∪ prev) : Set X) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(𝒦 α \ (D ∪ prev) : Set X) + #(D ∪ prev : Set X) := Cardinal.mk_union_le _ _
          _ < lam := Cardinal.add_lt_of_lt hlam ((Cardinal.lt_aleph0_of_finite _).trans_le hlam)
            hbad_lt
      exact (h𝒦 α ▸ hlt').false
    obtain ⟨x₁, hx₁⟩ := hrem.nonempty
    obtain ⟨x₂, hx₂⟩ := (hrem.sdiff (finite_singleton x₁)).nonempty
    exact ⟨(x₁, x₂), hx₁.1, hx₂.1.1, fun h ↦ hx₂.2 h.symm, hx₁.2, hx₂.1.2⟩
  -- Define `pair : Λ → X × X` by well-founded recursion.
  let pair : Λ → X × X :=
    WellFounded.fix (wellFounded_lt (α := Λ)) fun α rec ↦
      let prev : Set X := ⋃ β : Set.Iio α, {(rec β.val β.property).1, (rec β.val β.property).2}
      if h : #prev < lam then (htwo α prev h).choose else (Classical.choice (by
        have hne : (𝒦 α).Nonempty := by
          rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, h𝒦 α]
          exact (lt_of_lt_of_le Cardinal.aleph0_pos hlam).ne'
        exact ⟨(hne.some, hne.some)⟩))
  have hprev_lt : ∀ α : Λ,
      #(⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2} : Set X) < lam := fun α ↦ by
    calc
      #(⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2} : Set X)
          ≤ Cardinal.sum (fun β : Set.Iio α ↦ #({(pair β.val).1, (pair β.val).2} : Set X)) :=
        Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Set.Iio α ↦ (2 : Cardinal.{0})) := by
        refine Cardinal.sum_le_sum _ _ fun β ↦ ?_
        calc
          #({(pair β.val).1, (pair β.val).2} : Set X)
              ≤ #({(pair β.val).2} : Set X) + 1 := Cardinal.mk_insert_le
          _ = 2 := by rw [Cardinal.mk_singleton]; norm_num
      _ = #(Set.Iio α) * 2 := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ < lam := Cardinal.mul_lt_of_lt hlam (hIio_lt α)
        ((by norm_num : (2 : Cardinal.{0}) < ℵ₀).trans_le hlam)
  have hpair_spec : ∀ α : Λ,
      (pair α).1 ∈ 𝒦 α ∧ (pair α).2 ∈ 𝒦 α ∧ (pair α).1 ≠ (pair α).2 ∧
      (pair α).1 ∉ D ∪ (⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2}) ∧
      (pair α).2 ∉ D ∪ (⋃ β : Set.Iio α, {(pair β.val).1, (pair β.val).2}) := fun α ↦ by
    have hEq : pair α = (htwo α _ (hprev_lt α)).choose := by
      dsimp only [pair]; rw [WellFounded.fix_eq, dite_eq_left (hprev_lt α)]
    rw [hEq]
    exact (htwo α _ (hprev_lt α)).choose_spec
  let E : Set X := range (fun α : Λ ↦ (pair α).1)
  let Z : Set X := range (fun α : Λ ↦ (pair α).2)
  have he_inj : Injective (fun α : Λ ↦ (pair α).1) := by
    intro α β h
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exfalso
      apply (hpair_spec β).2.2.2.1
      exact Or.inr (mem_iUnion.mpr ⟨⟨α, hlt⟩, Or.inl h.symm⟩)
    · rfl
    · exfalso
      apply (hpair_spec α).2.2.2.1
      exact Or.inr (mem_iUnion.mpr ⟨⟨β, hgt⟩, Or.inl h⟩)
  refine ⟨E, Z, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Set.disjoint_left]; rintro _ ⟨α, rfl⟩ hD'; exact (hpair_spec α).2.2.2.1 (Or.inl hD')
  · rw [Set.disjoint_left]; rintro _ ⟨α, rfl⟩ hD'; exact (hpair_spec α).2.2.2.2 (Or.inl hD')
  · rw [Set.disjoint_left]
    rintro _ ⟨α, rfl⟩ ⟨β, hEq⟩
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact (hpair_spec β).2.2.2.2 (Or.inr (mem_iUnion.mpr ⟨⟨α, hlt⟩, Or.inl hEq⟩))
    · exact (hpair_spec α).2.2.1 hEq.symm
    · exact (hpair_spec α).2.2.2.1 (Or.inr (mem_iUnion.mpr ⟨⟨β, hgt⟩, Or.inr hEq.symm⟩))
  · rw [Cardinal.mk_range_eq _ he_inj, Cardinal.mk_toType, Cardinal.card_ord]
  · intro α; exact ⟨(pair α).2, ⟨α, rfl⟩, (hpair_spec α).2.1⟩

/-! #### 2A: `BernsteinBetaN` (pure ZFC witness to `(0, 0, 3, 1, 3, 2)`) -/

/-- The standard Stone–Čech topology on `Ultrafilter ℕ`: basic open sets are `{u | A ∈ u}`. -/
def betaNatIsOpen (U : Set (Ultrafilter ℕ)) : Prop :=
  ∀ u ∈ U, ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → v ∈ U

/-- If `{n} ∈ v` for an ultrafilter `v` on `ℕ`, then `v = pure n`. -/
theorem eq_pure_of_singleton_mem {n : ℕ} {v : Ultrafilter ℕ} (h : ({n} : Set ℕ) ∈ v) :
    v = pure n :=
  Ultrafilter.ext fun A ↦
    ⟨fun hAv ↦ by
      obtain ⟨m, hm1, hm2⟩ := v.nonempty_of_mem (Filter.inter_mem h hAv)
      exact (mem_singleton_iff.mp hm1) ▸ hm2,
     fun hnA ↦ Filter.mem_of_superset h (singleton_subset_iff.mpr hnA)⟩

/-- Every infinite `betaNat`-closed subset `K` of `Ultrafilter ℕ` has cardinality `2 ^ 𝔠` in pure
ZFC (by picking a countably infinite discrete sequence with pairwise disjoint clopen cylinders and
binding along `Ultrafilter ℕ`). -/
theorem mk_eq_two_pow_continuum_of_infinite_betaNatClosed {K : Set (Ultrafilter ℕ)}
    (hKclosed : betaNatIsOpen Kᶜ) (hKinf : K.Infinite) :
    #K = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  classical
  refine le_antisymm ?_ ?_
  · calc
      #K ≤ #(Ultrafilter ℕ) := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := Cardinal.mk_ultrafilter_of_infinite
      _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
        rw [Cardinal.mk_nat, Cardinal.two_power_aleph0]
  · -- Recursively pick `(u n, A n, L n)` with `L n ⊆ K` infinite, `u n ∈ L n`, `A n ∈ u n`,
    -- `L (n + 1) = L n ∩ {v | A n ∉ v}` infinite.
    have hsplit : ∀ L : Set (Ultrafilter ℕ), L.Infinite →
        ∃ p : Ultrafilter ℕ × Set ℕ, p.1 ∈ L ∧ p.2 ∈ p.1 ∧
          (L ∩ {v : Ultrafilter ℕ | p.2 ∉ v}).Infinite := by
      intro L hLinf
      obtain ⟨p, hpL⟩ := hLinf.nonempty
      obtain ⟨q, hqL, hqp⟩ := (hLinf.sdiff (finite_singleton p)).nonempty
      have hex : ∃ A : Set ℕ, A ∈ p ∧ A ∉ q := by
        by_contra hall; push Not at hall
        apply hqp
        exact Ultrafilter.ext fun A ↦ ⟨fun hAq ↦ by
          by_contra hAp
          exact Ultrafilter.compl_mem_iff_notMem.mp
            (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hAp)) hAq, hall A⟩
      obtain ⟨A, hAp, hAq⟩ := hex
      by_cases h1 : (L ∩ {v : Ultrafilter ℕ | A ∉ v}).Infinite
      · exact ⟨(p, A), hpL, hAp, h1⟩
      · have h2 : (L ∩ {v : Ultrafilter ℕ | Aᶜ ∉ v}).Infinite := by
          have hcov : L ⊆ (L ∩ {v : Ultrafilter ℕ | A ∉ v}) ∪
              (L ∩ {v : Ultrafilter ℕ | Aᶜ ∉ v}) := by
            intro v hvL
            by_cases hAv : A ∈ v
            · right; exact ⟨hvL, fun hAc ↦ Ultrafilter.compl_mem_iff_notMem.mp hAc hAv⟩
            · left; exact ⟨hvL, hAv⟩
          by_contra hfin2
          rw [Set.not_infinite] at h1 hfin2
          exact hLinf ((h1.union hfin2).subset hcov)
        exact ⟨(q, Aᶜ), hqL, Ultrafilter.compl_mem_iff_notMem.mpr hAq, h2⟩
    let step : {L : Set (Ultrafilter ℕ) // L.Infinite} →
        (Ultrafilter ℕ × Set ℕ) × {L : Set (Ultrafilter ℕ) // L.Infinite} := fun L ↦
      let h := hsplit L.val L.property
      (h.choose, ⟨L.val ∩ {v | h.choose.2 ∉ v}, h.choose_spec.2.2⟩)
    let state : ℕ → {L : Set (Ultrafilter ℕ) // L.Infinite} :=
      Nat.rec ⟨K, hKinf⟩ fun _ prev ↦ (step prev).2
    let u : ℕ → Ultrafilter ℕ := fun n ↦ (step (state n)).1.1
    let Araw : ℕ → Set ℕ := fun n ↦ (step (state n)).1.2
    have hstate_sub : ∀ n, (state n).val ⊆ K := by
      intro n; induction n with
      | zero => exact Subset.rfl
      | succ m ih => exact inter_subset_left.trans ih
    have hstate_anti : ∀ m n, m ≤ n → (state n).val ⊆ (state m).val := by
      intro m n hmn
      induction hmn with
      | refl => exact Subset.rfl
      | @step k _ ih => exact inter_subset_left.trans ih
    have hu_mem_state : ∀ n, u n ∈ (state n).val := fun n ↦
      (hsplit (state n).val (state n).property).choose_spec.1
    have hu_mem_K : ∀ n, u n ∈ K := fun n ↦ hstate_sub n (hu_mem_state n)
    have hAraw_mem : ∀ n, Araw n ∈ u n := fun n ↦
      (hsplit (state n).val (state n).property).choose_spec.2.1
    have hAraw_not_mem : ∀ m n, m < n → Araw m ∉ u n := by
      intro m n hmn
      have hmem : u n ∈ (state (m + 1)).val := hstate_anti (m + 1) n hmn (hu_mem_state n)
      exact hmem.2
    -- Disjointify `A n := Araw n \ ⋃ m < n, Araw m`.
    let A : ℕ → Set ℕ := fun n ↦ Araw n \ ⋃ m < n, Araw m
    have hA_mem : ∀ n, A n ∈ u n := by
      intro n
      have hcompl : (⋃ m < n, Araw m)ᶜ ∈ u n := by
        have hEq : (⋃ m < n, Araw m)ᶜ = ⋂ m ∈ Finset.range n, (Araw m)ᶜ := by
          ext x; simp [Finset.mem_range]
        rw [hEq]
        exact (Filter.biInter_finset_mem (Finset.range n)).mpr fun m hm ↦
          Ultrafilter.compl_mem_iff_notMem.mpr (hAraw_not_mem m n (Finset.mem_range.mp hm))
      exact Filter.inter_mem (hAraw_mem n) hcompl
    have hA_disj : Pairwise (Disjoint on A) := by
      intro m n hne
      change Disjoint (A m) (A n)
      rw [Set.disjoint_left]
      intro x hxm hxn
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hxn.2 (mem_iUnion₂.mpr ⟨m, hlt, hxm.1⟩)
      · exact hxm.2 (mem_iUnion₂.mpr ⟨n, hgt, hxn.1⟩)
    -- Embed `Ultrafilter ℕ` into `K` via `v ↦ v.bind u`!
    let Ψ : Ultrafilter ℕ → Ultrafilter ℕ := fun v ↦ v.bind u
    have hΨ_mem : ∀ v : Ultrafilter ℕ, Ψ v ∈ K := by
      intro v
      by_contra hnotK
      obtain ⟨S, hSv, hSdisj⟩ := hKclosed (Ψ v) hnotK
      have hmemS : {n : ℕ | S ∈ u n} ∈ v := hSv
      obtain ⟨n, hn⟩ := v.nonempty_of_mem hmemS
      exact hSdisj (u n) hn (hu_mem_K n)
    have hΨ_inj : Injective Ψ := by
      intro v₁ v₂ hEq
      apply Ultrafilter.ext
      intro T
      let S : Set ℕ := ⋃ n ∈ T, A n
      have hSiff : ∀ n : ℕ, S ∈ u n ↔ n ∈ T := fun n ↦ by
        constructor
        · intro hSun
          by_contra hnT
          have hdisj : Disjoint (A n) S := by
            rw [Set.disjoint_left]
            intro x hxn hxS
            rcases mem_iUnion₂.mp hxS with ⟨m, hmT, hxm⟩
            have hnm : n ≠ m := fun h ↦ hnT (h ▸ hmT)
            exact Set.disjoint_left.mp (hA_disj hnm) hxn hxm
          have hempty : (∅ : Set ℕ) ∈ u n :=
            Filter.mem_of_superset (Filter.inter_mem (hA_mem n) hSun)
              (Set.disjoint_iff_inter_eq_empty.mp hdisj).le
          exact (u n).empty_notMem hempty
        · intro hnT
          exact Filter.mem_of_superset (hA_mem n) (subset_biUnion_of_mem hnT)
      have h1 : S ∈ Ψ v₁ ↔ T ∈ v₁ := by
        change {n : ℕ | S ∈ u n} ∈ v₁ ↔ T ∈ v₁
        have hset : {n : ℕ | S ∈ u n} = T := by ext n; exact hSiff n
        rw [hset]
      have h2 : S ∈ Ψ v₂ ↔ T ∈ v₂ := by
        change {n : ℕ | S ∈ u n} ∈ v₂ ↔ T ∈ v₂
        have hset : {n : ℕ | S ∈ u n} = T := by ext n; exact hSiff n
        rw [hset]
      rw [← h1, hEq, h2]
    have hmkU : #(Ultrafilter ℕ) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
      rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rw [← hmkU]
    exact Cardinal.mk_le_of_injective (f := fun v : Ultrafilter ℕ ↦ (⟨Ψ v, hΨ_mem v⟩ : K))
      fun _ _ h ↦ hΨ_inj (congrArg Subtype.val h)

/-- Existence of the Bernstein partition `(E, Z)` of `Ultrafilter ℕ \ range pure` in pure ZFC. -/
theorem exists_bernstein_betaNat :
    ∃ E Z : Set (Ultrafilter ℕ),
      Disjoint E (range (pure : ℕ → Ultrafilter ℕ)) ∧
      Disjoint Z (range (pure : ℕ → Ultrafilter ℕ)) ∧
      Disjoint E Z ∧
      #E = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
      ∀ K : Set (Ultrafilter ℕ), betaNatIsOpen Kᶜ →
        Disjoint K (range (pure : ℕ → Ultrafilter ℕ)) → Disjoint K Z → K.Finite := by
  classical
  let lam : Cardinal.{0} := (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
  have hlam : (ℵ₀ : Cardinal.{0}) ≤ lam :=
    Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  let D : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  have hD : #D < lam :=
    (Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])).trans_lt
      (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _))
  let Fam : Set (Set (Ultrafilter ℕ)) :=
    {K | betaNatIsOpen Kᶜ ∧ Disjoint K D ∧ K.Infinite}
  -- Every `betaNatIsOpen` set is uniquely determined by `{A : Set ℕ | {v | A ∈ v} ⊆ U}`,
  -- so `#Fam ≤ #(Set (Set ℕ)) = 2 ^ 𝔠 = lam`.
  have hFam_le : #Fam ≤ lam := by
    let code : Fam → Set (Set ℕ) := fun K ↦ {A : Set ℕ | ∀ v : Ultrafilter ℕ, A ∈ v → v ∈ K.valᶜ}
    have hinj : Injective code := by
      intro K₁ K₂ hEq
      apply Subtype.ext
      apply compl_injective
      ext u
      constructor
      · intro hu
        obtain ⟨A, hAu, hAsub⟩ := K₁.property.1 u hu
        have hA2 : A ∈ code K₂ := hEq ▸ hAsub
        exact hA2 u hAu
      · intro hu
        obtain ⟨A, hAu, hAsub⟩ := K₂.property.1 u hu
        have hA1 : A ∈ code K₁ := hEq.symm ▸ hAsub
        exact hA1 u hAu
    calc
      #Fam ≤ #(Set (Set ℕ)) := Cardinal.mk_le_of_injective hinj
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := by rw [Cardinal.mk_set, Cardinal.mk_set]
      _ = lam := by rw [Cardinal.mk_nat, Cardinal.two_power_aleph0]
  have hFam_ne : Fam.Nonempty := by
    refine ⟨Dᶜ, ?_, disjoint_compl_left, ?_⟩
    · intro u hu
      rcases not_not.mp hu with ⟨n, rfl⟩
      exact ⟨{n}, rfl, fun v hv hvDc ↦ hvDc ⟨n, (eq_pure_of_singleton_mem hv).symm⟩⟩
    · by_contra hfin
      rw [Set.not_infinite] at hfin
      have : Finite (Dᶜ : Set (Ultrafilter ℕ)) := hfin.to_subtype
      have htot : #(Ultrafilter ℕ) < lam := by
        have hcov : (Set.univ : Set (Ultrafilter ℕ)) ⊆ D ∪ Dᶜ := fun _ _ ↦ em _
        calc
          #(Ultrafilter ℕ) = #(Set.univ : Set (Ultrafilter ℕ)) := Cardinal.mk_univ.symm
          _ ≤ #(D ∪ Dᶜ : Set _) := Cardinal.mk_le_mk_of_subset hcov
          _ ≤ #D + #(Dᶜ : Set _) := Cardinal.mk_union_le _ _
          _ < lam := Cardinal.add_lt_of_lt hlam hD ((Cardinal.lt_aleph0_of_finite _).trans_le hlam)
      have hmkU : #(Ultrafilter ℕ) = lam := by
        rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
      exact (hmkU ▸ htot).false
  have : Nonempty Fam := hFam_ne.to_subtype
  have hsurj_le : #Fam ≤ #(lam.ord.ToType) := by
    rw [Cardinal.mk_toType, Cardinal.card_ord]; exact hFam_le
  obtain ⟨eF, heF⟩ := exists_surj_of_le_mk hsurj_le
  obtain ⟨E, Z, hED, hZD, hEZ, hEcard, hZhit⟩ :=
    exists_bernstein_split hlam hD (fun α ↦ (eF α).val) fun α ↦
      mk_eq_two_pow_continuum_of_infinite_betaNatClosed (eF α).property.1 (eF α).property.2.2
  refine ⟨E, Z, hED, hZD, hEZ, hEcard, fun K hKcl hKD hKZ ↦ ?_⟩
  by_contra hKinf
  obtain ⟨α, hα⟩ := heF ⟨K, hKcl, hKD, hKinf⟩
  obtain ⟨z, hzZ, hzK⟩ := hZhit α
  have hKeq' : (eF α).val = K := congrArg Subtype.val hα
  rw [hKeq'] at hzK
  exact Set.disjoint_left.mp hKZ hzK hzZ

/-- Chosen Bernstein subset `E ⊆ Ultrafilter ℕ \ range pure`. -/
noncomputable def bernBetaE : Set (Ultrafilter ℕ) :=
  exists_bernstein_betaNat.choose

/-- Chosen Bernstein subset `Z ⊆ Ultrafilter ℕ \ range pure`. -/
noncomputable def bernBetaZ : Set (Ultrafilter ℕ) :=
  exists_bernstein_betaNat.choose_spec.choose

theorem bernBeta_spec :
    Disjoint bernBetaE (range (pure : ℕ → Ultrafilter ℕ)) ∧
    Disjoint bernBetaZ (range (pure : ℕ → Ultrafilter ℕ)) ∧
    Disjoint bernBetaE bernBetaZ ∧
    #bernBetaE = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
    ∀ K : Set (Ultrafilter ℕ), betaNatIsOpen Kᶜ →
      Disjoint K (range (pure : ℕ → Ultrafilter ℕ)) → Disjoint K bernBetaZ → K.Finite :=
  exists_bernstein_betaNat.choose_spec.choose_spec

/-- The Bernstein-partitioned `βℕ` space: points of `range pure` are isolated, points of `E` get
Katětov neighborhoods `{u} ∪ A`, and points of `Z` get standard `βℕ` neighborhoods `{v | A ∈ v}`.
It is `T₂`, ccc, separable, has `card = 2 ^ 𝔠`, `L ≤ 𝔠`, and a full discrete witness on `E`. -/
structure BernsteinBetaN : Type where
  /-- The underlying ultrafilter on `ℕ`. -/
  toUltrafilter : Ultrafilter ℕ

namespace BernsteinBetaN

theorem toUltrafilter_injective : Injective toUltrafilter := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

/-- Embedding of `ℕ` as isolated points. -/
def ofNat (n : ℕ) : BernsteinBetaN := ⟨pure n⟩

theorem ofNat_injective : Injective ofNat := fun _ _ h ↦
  Ultrafilter.pure_injective (congrArg toUltrafilter h)

instance : TopologicalSpace BernsteinBetaN where
  IsOpen U :=
    (∀ u ∈ toUltrafilter '' U, u ∉ range (pure : ℕ → Ultrafilter ℕ) → u ∉ bernBetaZ →
      ∃ A : Set ℕ, A ∈ u ∧ ∀ n ∈ A, ofNat n ∈ U) ∧
    (∀ u ∈ toUltrafilter '' U, u ∈ bernBetaZ →
      ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun _ _ ↦ trivial⟩,
    fun _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun u ⟨⟨w⟩, hw, hwEq⟩ hnp hnz ↦ ?_, fun u ⟨⟨w⟩, hw, hwEq⟩ hz ↦ ?_⟩
    · subst hwEq
      obtain ⟨A₁, hA₁u, hA₁⟩ := h₁.1 w ⟨⟨w⟩, hw.1, rfl⟩ hnp hnz
      obtain ⟨A₂, hA₂u, hA₂⟩ := h₂.1 w ⟨⟨w⟩, hw.2, rfl⟩ hnp hnz
      exact ⟨A₁ ∩ A₂, Filter.inter_mem hA₁u hA₂u, fun n hn ↦ ⟨hA₁ n hn.1, hA₂ n hn.2⟩⟩
    · subst hwEq
      obtain ⟨A₁, hA₁u, hA₁⟩ := h₁.2 w ⟨⟨w⟩, hw.1, rfl⟩ hz
      obtain ⟨A₂, hA₂u, hA₂⟩ := h₂.2 w ⟨⟨w⟩, hw.2, rfl⟩ hz
      exact ⟨A₁ ∩ A₂, Filter.inter_mem hA₁u hA₂u, fun v hv ↦
        ⟨hA₁ v (Filter.mem_of_superset hv inter_subset_left),
         hA₂ v (Filter.mem_of_superset hv inter_subset_right)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun u ⟨⟨w⟩, ⟨U, hUS, hwU⟩, hwEq⟩ hnp hnz ↦ ?_,
      fun u ⟨⟨w⟩, ⟨U, hUS, hwU⟩, hwEq⟩ hz ↦ ?_⟩
    · subst hwEq
      obtain ⟨A, hAu, hAsub⟩ := (hS U hUS).1 w ⟨⟨w⟩, hwU, rfl⟩ hnp hnz
      exact ⟨A, hAu, fun n hn ↦ mem_sUnion.mpr ⟨U, hUS, hAsub n hn⟩⟩
    · subst hwEq
      obtain ⟨A, hAu, hAsub⟩ := (hS U hUS).2 w ⟨⟨w⟩, hwU, rfl⟩ hz
      exact ⟨A, hAu, fun v hv ↦ mem_sUnion.mpr ⟨U, hUS, hAsub v hv⟩⟩

theorem isOpen_iff {U : Set BernsteinBetaN} :
    IsOpen U ↔
      (∀ u ∈ toUltrafilter '' U, u ∉ range (pure : ℕ → Ultrafilter ℕ) → u ∉ bernBetaZ →
        ∃ A : Set ℕ, A ∈ u ∧ ∀ n ∈ A, ofNat n ∈ U) ∧
      (∀ u ∈ toUltrafilter '' U, u ∈ bernBetaZ →
        ∃ A : Set ℕ, A ∈ u ∧ ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U) := Iff.rfl

theorem isOpen_basic (A : Set ℕ) : IsOpen {x : BernsteinBetaN | A ∈ x.toUltrafilter} := by
  rw [isOpen_iff]
  refine ⟨fun u ⟨⟨w⟩, hw, hwEq⟩ _ _ ↦ ?_, fun u ⟨⟨w⟩, hw, hwEq⟩ _ ↦ ?_⟩
  · subst hwEq; exact ⟨A, hw, fun n hn ↦ hn⟩
  · subst hwEq; exact ⟨A, hw, fun v hv ↦ hv⟩

instance : T2Space BernsteinBetaN where
  t2 a b hne := by
    have hne' : a.toUltrafilter ≠ b.toUltrafilter := fun h ↦ hne (toUltrafilter_injective h)
    have hex : ∃ A : Set ℕ, A ∈ a.toUltrafilter ∧ A ∉ b.toUltrafilter := by
      by_contra hall; push Not at hall
      apply hne'
      exact Ultrafilter.ext fun A ↦ ⟨hall A, fun hAb ↦ by
        by_contra hAa
        exact (Ultrafilter.compl_mem_iff_notMem.mp
          (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hAa))) hAb⟩
    obtain ⟨A, hAa, hAb⟩ := hex
    refine ⟨{x | A ∈ x.toUltrafilter}, {x | Aᶜ ∈ x.toUltrafilter}, isOpen_basic A,
      isOpen_basic Aᶜ, hAa, Ultrafilter.compl_mem_iff_notMem.mpr hAb, ?_⟩
    rw [Set.disjoint_left]
    intro x hxA hxAc
    exact (Ultrafilter.compl_mem_iff_notMem.mp hxAc) hxA

instance : Infinite BernsteinBetaN :=
  Infinite.of_injective ofNat ofNat_injective

theorem card_eq : card BernsteinBetaN = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  rw [card_eq_mk]
  have e : BernsteinBetaN ≃ Ultrafilter ℕ :=
    ⟨toUltrafilter, BernsteinBetaN.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat,
    Cardinal.two_power_aleph0]

theorem dense_range_ofNat : Dense (range ofNat) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨u⟩, huU⟩
  by_cases hp : u ∈ range (pure : ℕ → Ultrafilter ℕ)
  · rcases hp with ⟨n, rfl⟩; exact ⟨ofNat n, huU, ⟨n, rfl⟩⟩
  · by_cases hz : u ∈ bernBetaZ
    · obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp hU).2 u ⟨⟨u⟩, huU, rfl⟩ hz
      obtain ⟨n, hnA⟩ := u.nonempty_of_mem hAu
      exact ⟨ofNat n, hAsub (pure n) hnA, ⟨n, rfl⟩⟩
    · obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp hU).1 u ⟨⟨u⟩, huU, rfl⟩ hp hz
      obtain ⟨n, hnA⟩ := u.nonempty_of_mem hAu
      exact ⟨ofNat n, hAsub n hnA, ⟨n, rfl⟩⟩

theorem density_eq : density BernsteinBetaN = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((density_le_of_dense dense_range_ofNat).trans
    (max_le le_rfl (Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])))) (aleph0_le_density _)

theorem cellularity_eq : cellularity BernsteinBetaN = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans density_eq.le) (aleph0_le_cellularity _)

theorem lindelofDegree_le_continuum :
    lindelofDegree BernsteinBetaN ≤ (𝔠 : Cardinal.{0}) := by
  rw [lindelofDegree_le_iff Cardinal.aleph0_lt_continuum.le]
  intro 𝒰 h𝒰open h𝒰cov
  classical
  let good : Set (Set ℕ) := {A | ∃ U ∈ 𝒰, ∀ v : Ultrafilter ℕ, A ∈ v → (⟨v⟩ : BernsteinBetaN) ∈ U}
  choose covA hcovA𝒰 hcovAsub using fun A : good ↦ A.property
  let W : Set (Ultrafilter ℕ) := ⋃ A : good, {v : Ultrafilter ℕ | A.val ∈ v}
  have hWopen : betaNatIsOpen W := by
    intro v hv
    rcases mem_iUnion.mp hv with ⟨A, hAv⟩
    exact ⟨A.val, hAv, fun w hw ↦ mem_iUnion.mpr ⟨A, hw⟩⟩
  have hZsubW : bernBetaZ ⊆ W := by
    intro u huZ
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨u⟩ : BernsteinBetaN)) with ⟨U, hU𝒰, huU⟩
    obtain ⟨A, hAu, hAsub⟩ := (isOpen_iff.mp (h𝒰open U hU𝒰)).2 u ⟨⟨u⟩, huU, rfl⟩ huZ
    exact mem_iUnion.mpr ⟨⟨A, U, hU𝒰, hAsub⟩, hAu⟩
  -- `K := Wᶜ \ range pure` is `betaNat`-closed, disjoint from `range pure` and `bernBetaZ`,
  -- hence finite!
  let K : Set (Ultrafilter ℕ) := Wᶜ \ range (pure : ℕ → Ultrafilter ℕ)
  have hKcl : betaNatIsOpen Kᶜ := by
    intro u hu
    by_cases huW : u ∈ W
    · obtain ⟨A, hAu, hAsub⟩ := hWopen u huW
      exact ⟨A, hAu, fun v hv hbad ↦ hbad.1 (hAsub v hv)⟩
    · have hup : u ∈ range (pure : ℕ → Ultrafilter ℕ) := by
        by_contra hnp; exact hu ⟨huW, hnp⟩
      rcases hup with ⟨n, rfl⟩
      exact ⟨{n}, rfl, fun v hv hbad ↦ hbad.2 ⟨n, (eq_pure_of_singleton_mem hv).symm⟩⟩
  have hKfin : K.Finite :=
    bernBeta_spec.2.2.2.2 K hKcl disjoint_sdiff_left
      (Set.disjoint_left.mpr fun z hzK hzZ ↦ hzK.1 (hZsubW hzZ))
  -- Cover `K` (finite) and `range ofNat` (countable) directly.
  choose covK hcovK𝒰 hcovKmem using fun u : K ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨u.val⟩ : BernsteinBetaN))
  choose covN hcovN𝒰 hcovNmem using fun n : ℕ ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (ofNat n))
  let 𝒱 : Set (Set BernsteinBetaN) := range covA ∪ range covK ∪ range covN
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · rintro U ((⟨A, rfl⟩ | ⟨u, rfl⟩) | ⟨n, rfl⟩)
    · exact hcovA𝒰 A
    · exact hcovK𝒰 u
    · exact hcovN𝒰 n
  · have hA : #(range covA) ≤ (𝔠 : Cardinal.{0}) := by
      calc
        #(range covA) ≤ #good := Cardinal.mk_range_le
        _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
        _ = 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    have hK : #(range covK) ≤ (ℵ₀ : Cardinal.{0}) := by
      have := hKfin.to_subtype
      exact Cardinal.mk_range_le.trans (Cardinal.lt_aleph0_of_finite _).le
    have hN : #(range covN) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])
    have hcinf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
    calc
      #𝒱 ≤ #(range covA ∪ range covK : Set _) + #(range covN) := Cardinal.mk_union_le _ _
      _ ≤ (#(range covA) + #(range covK)) + #(range covN) :=
        add_le_add (Cardinal.mk_union_le _ _) le_rfl
      _ ≤ (𝔠 + ℵ₀) + ℵ₀ := add_le_add (add_le_add hA hK) hN
      _ = 𝔠 := by
        rw [Cardinal.add_eq_max hcinf, max_eq_left hcinf,
          Cardinal.add_eq_max hcinf, max_eq_left hcinf]
  · ext ⟨u⟩; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases huW : u ∈ W
    · rcases mem_iUnion.mp huW with ⟨A, hAu⟩
      exact ⟨covA A, Or.inl (Or.inl ⟨A, rfl⟩), hcovAsub A u hAu⟩
    · by_cases hup : u ∈ range (pure : ℕ → Ultrafilter ℕ)
      · rcases hup with ⟨n, rfl⟩
        exact ⟨covN n, Or.inr ⟨n, rfl⟩, hcovNmem n⟩
      · exact ⟨covK ⟨u, huW, hup⟩, Or.inl (Or.inr ⟨⟨u, huW, hup⟩, rfl⟩), hcovKmem ⟨u, huW, hup⟩⟩

/-- Full-cardinality discrete witness on `BernsteinBetaN` via `bernBetaE`. -/
noncomputable def discreteWitness : DiscreteWitness BernsteinBetaN where
  idx := bernBetaE
  mk_idx_eq := by
    rw [bernBeta_spec.2.2.2.1, ← card_eq_mk (X := BernsteinBetaN), card_eq]
  infinite := inferInstance
  pt u := ⟨u.val⟩
  openSet u := insert ⟨u.val⟩ (range ofNat)
  isOpen_openSet u := by
    rw [isOpen_iff]
    refine ⟨fun v _ _ _ ↦ ⟨Set.univ, Filter.univ_mem, fun n _ ↦ Or.inr ⟨n, rfl⟩⟩,
      fun v ⟨⟨w⟩, hw, hwEq⟩ hvZ ↦ ?_⟩
    exfalso
    subst hwEq
    rcases hw with hEq | ⟨n, hEq⟩
    · have hwEq : w = u.val := congrArg toUltrafilter hEq
      exact Set.disjoint_left.mp bernBeta_spec.2.2.1 u.property (hwEq ▸ hvZ)
    · have hwEq : pure n = w := congrArg toUltrafilter hEq
      exact Set.disjoint_left.mp bernBeta_spec.2.1 hvZ ⟨n, hwEq⟩
  mem_openSet_iff v u := by
    constructor
    · rintro (hEq | ⟨n, hEq⟩)
      · exact Subtype.ext (congrArg toUltrafilter hEq)
      · exfalso
        have hvEq : pure n = v.val := congrArg toUltrafilter hEq
        exact Set.disjoint_left.mp bernBeta_spec.1 v.property ⟨n, hvEq⟩
    · rintro rfl; exact mem_insert _ _

end BernsteinBetaN

/-- Pure-ZFC witness to `(0, 0, 3, 1, 3, 2)`:
`IndepTailApex BernsteinBetaN ⊕ NiemytzkiSub 𝔠` realizes
`(ℵ₀, ℵ₀, 2 ^ (2 ^ 𝔠), 𝔠, 2 ^ (2 ^ 𝔠), 2 ^ 𝔠)` in pure ZFC! -/
theorem classicSixVec_bernsteinBetaN_apex_sum_niemytzki :
    classicSixVec (IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness ⊕
        NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl) =
      ![(ℵ₀ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})),
        (𝔠 : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})] := by
  let A := IndepTailApex BernsteinBetaN BernsteinBetaN.discreteWitness
  let N := NiemytzkiSub (𝔠 : Cardinal.{0}) le_rfl
  have hc0 : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  have : Infinite N := NiemytzkiSub.infinite le_rfl
  have hA := classicSixVec_indepTailApex BernsteinBetaN.discreteWitness
  have hAc : cellularity A = ℵ₀ := by
    have h0 := congrFun hA 0
    simp only [classicSixVec, Matrix.cons_val] at h0
    exact h0.trans BernsteinBetaN.cellularity_eq
  have hAd : density A = ℵ₀ := by
    have h1 := congrFun hA 1
    simp only [classicSixVec, Matrix.cons_val] at h1
    exact h1.trans BernsteinBetaN.density_eq
  have hAw : weight A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
    have h2 := congrFun hA 2
    simp only [classicSixVec, Matrix.cons_val] at h2
    exact h2.trans (by rw [BernsteinBetaN.card_eq])
  have hAL : lindelofDegree A ≤ 𝔠 := by
    have h3 := congrFun hA 3
    simp only [classicSixVec, Matrix.cons_val] at h3
    change lindelofDegree A ≤ 𝔠
    rw [h3]; exact BernsteinBetaN.lindelofDegree_le_continuum
  have hAχ : character A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) := by
    have h4 := congrFun hA 4
    simp only [classicSixVec, Matrix.cons_val] at h4
    exact h4.trans (by rw [BernsteinBetaN.card_eq])
  have hAX : card A = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
    have h5 := congrFun hA 5
    simp only [classicSixVec, Matrix.cons_val] at h5
    exact h5.trans BernsteinBetaN.card_eq
  ext i; fin_cases i
  · have h := classicSixVec_sum A N 0
    simp only [classicSixVec] at h ⊢
    rw [h, hAc, NiemytzkiSub.cellularity_eq le_rfl, max_self]; rfl
  · have h := classicSixVec_sum A N 1
    simp only [classicSixVec] at h ⊢
    rw [h, hAd, NiemytzkiSub.density_eq le_rfl, max_self]; rfl
  · have h := classicSixVec_sum A N 2
    simp only [classicSixVec] at h ⊢
    rw [h, hAw, NiemytzkiSub.weight_eq hc0 le_rfl,
      max_eq_left ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)]; rfl
  · have h := classicSixVec_sum A N 3
    simp only [classicSixVec] at h ⊢
    rw [h, NiemytzkiSub.lindelofDegree_eq hc0 le_rfl, max_eq_right hAL]; rfl
  · have h := classicSixVec_sum A N 4
    simp only [classicSixVec] at h ⊢
    rw [h, hAχ, NiemytzkiSub.character_eq le_rfl,
      max_eq_left (hc0.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le))]; rfl
  · have h := classicSixVec_sum A N 5
    simp only [classicSixVec] at h ⊢
    rw [h, hAX, NiemytzkiSub.card_eq hc0 le_rfl, max_eq_left (Cardinal.cantor _).le]; rfl

/-! #### 2B: `BernsteinSigCant κ` via an independent family -/

/-- Chosen subset `E ⊆ Base κ \ D` in ZFC. -/
noncomputable def bernSigE {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Set (KatetovDenseSig.Base κ) :=
  (exists_independent_sigCant hκ).choose

/-- Chosen subset `Z ⊆ Base κ \ D` in ZFC. -/
noncomputable def bernSigZ {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Set (KatetovDenseSig.Base κ) :=
  (exists_independent_sigCant hκ).choose_spec.choose

theorem bernSig_spec {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Disjoint (bernSigE hκ) (sigCantDenseSet κ) ∧
    Disjoint (bernSigZ hκ) (sigCantDenseSet κ) ∧
    Disjoint (bernSigE hκ) (bernSigZ hκ) ∧
    #(bernSigE hκ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ∧
    ∀ K : Set (KatetovDenseSig.Base κ), IsClosed K → Disjoint K (bernSigZ hκ) →
      #K ≤ (2 : Cardinal.{0}) ^ κ :=
  (exists_independent_sigCant hκ).choose_spec.choose_spec

/-- The refinement of `SigmaZero κ × CantorCube (2 ^ κ)` in ZFC. -/
structure BernsteinSigCant {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Type where
  /-- The underlying point in `SigmaZero κ × CantorCube (2 ^ κ)`. -/
  toBase : KatetovDenseSig.Base κ

namespace BernsteinSigCant

variable {κ : Cardinal.{0}} {hκ : (ℵ₀ : Cardinal.{0}) ≤ κ}

theorem toBase_injective : Injective (toBase (hκ := hκ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

instance : TopologicalSpace (BernsteinSigCant hκ) where
  IsOpen U :=
    IsOpen ((Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
        (BernsteinSigCant.mk ⁻¹' U)) ∧
    (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∉ sigCantDenseSet κ → y ∉ bernSigZ hκ →
      ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
        V ∩ sigCantDenseSet κ ⊆ BernsteinSigCant.mk ⁻¹' U) ∧
    (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∈ bernSigZ hκ →
      ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧ V ⊆ BernsteinSigCant.mk ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, subset_univ _⟩,
    fun _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun y hy hD hZ ↦ ?_, fun y hy hZ ↦ ?_⟩
    · obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁.2.1 y hy.1 hD hZ
      obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂.2.1 y hy.2 hD hZ
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩,
        fun z hz ↦ ⟨hsub₁ ⟨hz.1.1, hz.2⟩, hsub₂ ⟨hz.1.2, hz.2⟩⟩⟩
    · obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁.2.2 y hy.1 hZ
      obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂.2.2 y hy.2 hZ
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩, fun z hz ↦ ⟨hsub₁ hz.1, hsub₂ hz.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun y hy hD hZ ↦ ?_, fun y hy hZ ↦ ?_⟩
    · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹' ⋃₀ S) =
          ⋃ U ∈ S, (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
            (BernsteinSigCant.mk ⁻¹' U) := by ext x; simp
      rw [hEq]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hy with ⟨U, hUS, hyU⟩
      obtain ⟨V, hV, hyV, hsub⟩ := (hS U hUS).2.1 y hyU hD hZ
      exact ⟨V, hV, hyV, hsub.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩
    · rcases mem_sUnion.mp hy with ⟨U, hUS, hyU⟩
      obtain ⟨V, hV, hyV, hsub⟩ := (hS U hUS).2.2 y hyU hZ
      exact ⟨V, hV, hyV, hsub.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {U : Set (BernsteinSigCant hκ)} :
    IsOpen U ↔
      IsOpen ((Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹' U)) ∧
      (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∉ sigCantDenseSet κ → y ∉ bernSigZ hκ →
        ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
          V ∩ sigCantDenseSet κ ⊆ BernsteinSigCant.mk ⁻¹' U) ∧
      (∀ y ∈ BernsteinSigCant.mk ⁻¹' U, y ∈ bernSigZ hκ →
        ∃ V : Set (KatetovDenseSig.Base κ), IsOpen V ∧ y ∈ V ∧
          V ⊆ BernsteinSigCant.mk ⁻¹' U) := Iff.rfl

theorem continuous_toBase : Continuous (toBase (hκ := hκ)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨hV.preimage continuous_subtypeVal,
    fun y hy _ _ ↦ ⟨V, hV, hy, inter_subset_left⟩,
    fun y hy _ ↦ ⟨V, hV, hy, Subset.rfl⟩⟩

instance : T2Space (BernsteinSigCant hκ) where
  t2 a b hne := by
    have hne' : a.toBase ≠ b.toBase := fun h ↦ hne (toBase_injective h)
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation hne'
    exact ⟨toBase ⁻¹' U, toBase ⁻¹' V, hU.preimage continuous_toBase,
      hV.preimage continuous_toBase, ha, hb, hdisj.preimage toBase⟩

instance infinite : Infinite (BernsteinSigCant hκ) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
    CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
  exact Infinite.of_injective BernsteinSigCant.mk fun _ _ h ↦ congrArg toBase h

theorem card_eq :
    card (BernsteinSigCant hκ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  have e : BernsteinSigCant hκ ≃ KatetovDenseSig.Base κ :=
    ⟨toBase, BernsteinSigCant.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_congr e]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5

/-- Homeomorphism `sigCantDenseSet κ ≃ₜ mk '' sigCantDenseSet κ`. -/
noncomputable def denseHomeomorph :
    sigCantDenseSet κ ≃ₜ (BernsteinSigCant.mk (hκ := hκ) '' sigCantDenseSet κ) where
  toFun d := ⟨⟨d.val⟩, ⟨d.val, d.property, rfl⟩⟩
  invFun q := ⟨q.val.toBase, by
    rcases q.property with ⟨y, hy, hEq⟩; exact (congrArg toBase hEq) ▸ hy⟩
  left_inv _ := rfl
  right_inv _ := by rcases ‹_› with ⟨⟨_⟩, _⟩; rfl
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU; exact (isOpen_iff.mp hU).1
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨BernsteinSigCant.mk (hκ := hκ) '' (V ∩ sigCantDenseSet κ), ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨?_, fun y hy hyD _ ↦ ?_, fun y hy hyZ ↦ ?_⟩
      · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
            (BernsteinSigCant.mk (hκ := hκ) ⁻¹'
              (BernsteinSigCant.mk (hκ := hκ) '' (V ∩ sigCantDenseSet κ))) =
            Subtype.val ⁻¹' V := by
          ext ⟨x, hx⟩; simp only [mem_preimage, mem_image, mem_inter_iff]
          refine ⟨fun ⟨z, ⟨hzV, _⟩, hEq⟩ ↦ ?_, fun hxV ↦ ⟨x, ⟨hxV, hx⟩, rfl⟩⟩
          have hzx : z = x := congrArg (toBase (hκ := hκ)) hEq
          exact hzx ▸ hzV
        rw [hEq]; exact hV.preimage continuous_subtypeVal
      · rcases hy with ⟨z, ⟨_, hzD⟩, hEq⟩
        have hzy : z = y := congrArg (toBase (hκ := hκ)) hEq
        exact absurd (hzy ▸ hzD) hyD
      · rcases hy with ⟨z, ⟨_, hzD⟩, hEq⟩
        have hzy : z = y := congrArg (toBase (hκ := hκ)) hEq
        exact absurd (hzy ▸ hzD)
          (Set.disjoint_left.mp (bernSig_spec hκ).2.1 hyZ)
    · ext ⟨x, hx⟩
      rcases hx with ⟨z, hzD, rfl⟩
      simp only [mem_preimage, mem_image, mem_inter_iff]
      refine ⟨fun ⟨w, ⟨hwV, _⟩, hEq⟩ ↦ ?_, fun hzV ↦ ⟨z, ⟨hzV, hzD⟩, rfl⟩⟩
      have hwz : w = z := congrArg (toBase (hκ := hκ)) hEq
      exact hwz ▸ hwV

theorem dense_mk_denseSet :
    Dense (BernsteinSigCant.mk (hκ := hκ) '' sigCantDenseSet κ) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨y⟩, hyU⟩
  by_cases hyD : y ∈ sigCantDenseSet κ
  · exact ⟨⟨y⟩, hyU, ⟨y, hyD, rfl⟩⟩
  · by_cases hyZ : y ∈ bernSigZ hκ
    · obtain ⟨V, hV, hyV, hsub⟩ := (isOpen_iff.mp hU).2.2 y hyU hyZ
      obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
      exact ⟨⟨z⟩, hsub hzV, ⟨z, hzD, rfl⟩⟩
    · obtain ⟨V, hV, hyV, hsub⟩ := (isOpen_iff.mp hU).2.1 y hyU hyD hyZ
      obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
      exact ⟨⟨z⟩, hsub ⟨hzV, hzD⟩, ⟨z, hzD, rfl⟩⟩

theorem cellularity_eq : cellularity (BernsteinSigCant hκ) = (ℵ₀ : Cardinal.{0}) := by
  rw [← cellularity_dense_subtype (dense_mk_denseSet (hκ := hκ)),
    ← cellularity_homeomorph (denseHomeomorph (hκ := hκ)),
    cellularity_dense_subtype (sigCantDenseSet_dense κ)]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 0

theorem density_eq : density (BernsteinSigCant hκ) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(BernsteinSigCant.mk (hκ := hκ) '' sigCantDenseSet κ) ≤ κ :=
      Cardinal.mk_image_le.trans (sigCantDenseSet_mk_le hκ)
    exact (density_le_of_dense dense_mk_denseSet).trans (max_le hκ hmk)
  · have hdBase : density (KatetovDenseSig.Base κ) = κ :=
      congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 1
    exact hdBase.symm.trans_le
      (density_le_of_continuous_surjective continuous_toBase fun y ↦ ⟨⟨y⟩, rfl⟩)

theorem lindelofDegree_le :
    lindelofDegree (BernsteinSigCant hκ) ≤ (2 : Cardinal.{0}) ^ κ := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  rw [lindelofDegree_le_iff h2κ]
  intro 𝒰 h𝒰open h𝒰cov
  classical
  have hwB : weight (KatetovDenseSig.Base κ) = (2 : Cardinal.{0}) ^ κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 2
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := exists_basis_mk_le_weight (KatetovDenseSig.Base κ)
  let good : Set ℬ := {b | ∃ U ∈ 𝒰, b.val ⊆ BernsteinSigCant.mk ⁻¹' U}
  choose covB hcovB𝒰 hcovBsub using fun b : good ↦ b.property
  let W : Set (KatetovDenseSig.Base κ) := ⋃ b : good, b.val.val
  have hWopen : IsOpen W := isOpen_iUnion fun b ↦ hℬbasis.isOpen b.val.property
  have hZsubW : bernSigZ hκ ⊆ W := by
    intro y hyZ
    rcases mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨y⟩ : BernsteinSigCant hκ)) with ⟨U, hU𝒰, hyU⟩
    obtain ⟨V, hV, hyV, hVsub⟩ := (isOpen_iff.mp (h𝒰open U hU𝒰)).2.2 y hyU hyZ
    obtain ⟨b, hbℬ, hyb, hbV⟩ := hℬbasis.mem_nhds_iff.mp (hV.mem_nhds hyV)
    exact mem_iUnion.mpr ⟨⟨⟨b, hbℬ⟩, U, hU𝒰, hbV.trans hVsub⟩, hyb⟩
  have hWc_mk : #(Wᶜ : Set (KatetovDenseSig.Base κ)) ≤ (2 : Cardinal.{0}) ^ κ :=
    (bernSig_spec hκ).2.2.2.2 Wᶜ hWopen.isClosed_compl
      (Set.disjoint_left.mpr fun z hzWc hzZ ↦ hzWc (hZsubW hzZ))
  choose covWc hcovWc𝒰 hcovWcmem using fun y : (Wᶜ : Set (KatetovDenseSig.Base κ)) ↦
    mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨y.val⟩ : BernsteinSigCant hκ))
  refine ⟨range covB ∪ range covWc, ?_, ?_, ?_⟩
  · rintro U (⟨b, rfl⟩ | ⟨y, rfl⟩)
    · exact hcovB𝒰 b
    · exact hcovWc𝒰 y
  · have h1 : #(range covB) ≤ (2 : Cardinal.{0}) ^ κ :=
      Cardinal.mk_range_le.trans ((Cardinal.mk_subtype_le _).trans (hℬcard.trans hwB.le))
    have h2 : #(range covWc) ≤ (2 : Cardinal.{0}) ^ κ := Cardinal.mk_range_le.trans hWc_mk
    calc
      #(range covB ∪ range covWc : Set _) ≤ #(range covB) + #(range covWc) :=
        Cardinal.mk_union_le _ _
      _ ≤ (2 : Cardinal.{0}) ^ κ + (2 : Cardinal.{0}) ^ κ := add_le_add h1 h2
      _ = (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.add_eq_max h2κ, max_self]
  · ext ⟨y⟩; simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hyW : y ∈ W
    · rcases mem_iUnion.mp hyW with ⟨b, hyb⟩
      exact ⟨covB b, Or.inl ⟨b, rfl⟩, hcovBsub b hyb⟩
    · exact ⟨covWc ⟨y, hyW⟩, Or.inr ⟨⟨y, hyW⟩, rfl⟩, hcovWcmem ⟨y, hyW⟩⟩

/-- Full-cardinality discrete witness on `BernsteinSigCant hκ` via `bernSigE`. -/
noncomputable def discreteWitness : DiscreteWitness (BernsteinSigCant hκ) where
  idx := bernSigE hκ
  mk_idx_eq := by
    rw [(bernSig_spec hκ).2.2.2.1, ← card_eq_mk (X := BernsteinSigCant hκ), card_eq]
  infinite := infinite
  pt y := ⟨y.val⟩
  openSet y := insert ⟨y.val⟩ (BernsteinSigCant.mk '' sigCantDenseSet κ)
  isOpen_openSet y := by
    rw [isOpen_iff]
    refine ⟨?_, fun z _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun w hw ↦ Or.inr ⟨w, hw.2, rfl⟩⟩,
      fun z hz hzZ ↦ ?_⟩
    · have hEq : (Subtype.val : sigCantDenseSet κ → KatetovDenseSig.Base κ) ⁻¹'
          (BernsteinSigCant.mk ⁻¹'
            insert (⟨y.val⟩ : BernsteinSigCant hκ)
              (BernsteinSigCant.mk '' sigCantDenseSet κ)) =
          Set.univ := by
        ext ⟨d, hd⟩; simp only [mem_preimage, mem_insert_iff, mem_image, mem_univ, iff_true]
        exact Or.inr ⟨d, hd, rfl⟩
      rw [hEq]; exact isOpen_univ
    · exfalso
      rcases hz with hEq | ⟨d, hd, hEq⟩
      · have hzEq : z = y.val := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ).2.2.1 y.property (hzEq ▸ hzZ)
      · have hdz : d = z := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ).2.1 hzZ (hdz ▸ hd)
  mem_openSet_iff z y := by
    constructor
    · rintro (hEq | ⟨d, hd, hEq⟩)
      · exact Subtype.ext (congrArg toBase hEq)
      · exfalso
        have hdz : d = z.val := congrArg toBase hEq
        exact Set.disjoint_left.mp (bernSig_spec hκ).1 z.property (hdz ▸ hd)
    · rintro rfl; exact mem_insert _ _

end BernsteinSigCant

/-- ZFC witness to `(0, k, k+3, k+1, k+3, k+2)`:
`IndepTailApex (BernsteinSigCant hκ) ⊕ KatetovDenseSub κ (2 ^ κ)` realizes
`(ℵ₀, κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ κ, 2 ^ (2 ^ (2 ^ κ)), 2 ^ (2 ^ κ))` in ZFC. -/
theorem classicSixVec_bernsteinSigCant_apex_sum_katetov {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (IndepTailApex (BernsteinSigCant hκ)
        (BernsteinSigCant.discreteWitness (hκ := hκ)) ⊕
        KatetovDenseSub κ ((2 : Cardinal.{0}) ^ κ)) =
      ![(ℵ₀ : Cardinal.{0}), κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)] := by
  let A := IndepTailApex (BernsteinSigCant hκ)
    (BernsteinSigCant.discreteWitness (hκ := hκ))
  let K := KatetovDenseSub κ ((2 : Cardinal.{0}) ^ κ)
  have hA := classicSixVec_indepTailApex
    (BernsteinSigCant.discreteWitness (hκ := hκ))
  have hK := classicSixVec_katetovDenseSub hκ (Cardinal.cantor κ).le le_rfl
  have hAc : cellularity A = ℵ₀ := by
    have h0 := congrFun hA 0
    simp only [classicSixVec, Matrix.cons_val] at h0
    exact h0.trans BernsteinSigCant.cellularity_eq
  have hAd : density A = κ := by
    have h1 := congrFun hA 1
    simp only [classicSixVec, Matrix.cons_val] at h1
    exact h1.trans BernsteinSigCant.density_eq
  have hAw : weight A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)) := by
    have h2 := congrFun hA 2
    simp only [classicSixVec, Matrix.cons_val] at h2
    exact h2.trans (by rw [BernsteinSigCant.card_eq])
  have hAL : lindelofDegree A ≤ (2 : Cardinal.{0}) ^ κ := by
    have h3 := congrFun hA 3
    simp only [classicSixVec, Matrix.cons_val] at h3
    change lindelofDegree A ≤ _
    rw [h3]; exact BernsteinSigCant.lindelofDegree_le
  have hAχ : character A =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)) := by
    have h4 := congrFun hA 4
    simp only [classicSixVec, Matrix.cons_val] at h4
    exact h4.trans (by rw [BernsteinSigCant.card_eq])
  have hAX : card A = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
    have h5 := congrFun hA 5
    simp only [classicSixVec, Matrix.cons_val] at h5
    exact h5.trans BernsteinSigCant.card_eq
  have hKc : cellularity K = ℵ₀ := congrFun hK 0
  have hKd : density K = κ := congrFun hK 1
  have hKw : weight K = (2 : Cardinal.{0}) ^ κ := congrFun hK 2
  have hKL : lindelofDegree K = (2 : Cardinal.{0}) ^ κ := congrFun hK 3
  have hKχ : character K = κ := congrFun hK 4
  have hKX : card K = (2 : Cardinal.{0}) ^ κ := congrFun hK 5
  ext i; fin_cases i
  · have h := classicSixVec_sum A K 0
    simp only [classicSixVec] at h ⊢
    rw [h, hAc, hKc, max_self]; rfl
  · have h := classicSixVec_sum A K 1
    simp only [classicSixVec] at h ⊢
    rw [h, hAd, hKd, max_self]; rfl
  · have h := classicSixVec_sum A K 2
    simp only [classicSixVec] at h ⊢
    rw [h, hAw, hKw, max_eq_left ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le)]; rfl
  · have h := classicSixVec_sum A K 3
    simp only [classicSixVec] at h ⊢
    rw [h, hKL, max_eq_right hAL]; rfl
  · have h := classicSixVec_sum A K 4
    simp only [classicSixVec] at h ⊢
    rw [h, hAχ, hKχ, max_eq_left
      ((Cardinal.cantor κ).le.trans ((Cardinal.cantor _).le.trans (Cardinal.cantor _).le))]; rfl
  · have h := classicSixVec_sum A K 5
    simp only [classicSixVec] at h ⊢
    rw [h, hAX, hKX, max_eq_left (Cardinal.cantor _).le]; rfl

/-! ### Part 3: `FirstCountableCMaxL` (GCH witness to `(2, 2, 2, 1, 0, 2)`) -/

/-- Every proper initial segment `Set.Iio α` of `SuccOrdIdx κ` has cardinality `≤ κ`. -/
theorem mk_Iio_succOrdIdx_le {κ : Cardinal.{0}} (α : SuccOrdIdx κ) :
    #(Set.Iio α) ≤ κ := by
  have hmk : Cardinal.lift.{1} #(Set.Iio α) = Cardinal.lift.{1} (ordOf α).card := by
    have h1 : Cardinal.lift.{1} #(Set.Iio α) = #(Set.Iio (ordOf α)) := by
      rw [← Cardinal.mk_uLift]
      refine Cardinal.mk_congr
        { toFun := fun x ↦ ⟨ordOf x.down.val, ordOf_lt_iff.mpr x.down.property⟩
          invFun := fun y ↦ ULift.up ⟨ofOrd y.val (y.property.trans (ordOf_lt α)), by
            change ofOrd y.val (y.property.trans (ordOf_lt α)) < α
            rw [← ordOf_lt_iff, ordOf_ofOrd]; exact y.property⟩
          left_inv := fun x ↦ by
            apply ULift.ext; apply Subtype.ext
            exact ordOf_injective (ordOf_ofOrd _ _)
          right_inv := fun y ↦ by apply Subtype.ext; exact ordOf_ofOrd _ _ }
    rw [h1, Ordinal.cardinalMk_Iio]
  rw [Cardinal.lift_inj.mp hmk]
  exact card_ordOf_le α

/-- Every closed initial segment `Set.Iic α` of `SuccOrdIdx κ` has cardinality `≤ κ`. -/
theorem mk_Iic_succOrdIdx_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (α : SuccOrdIdx κ) : #(Set.Iic α) ≤ κ := by
  have hsub : Set.Iic α ⊆ insert α (Set.Iio α) := fun x hx ↦ by
    rcases lt_or_eq_of_le (Set.mem_Iic.mp hx) with hlt | rfl
    · exact Or.inr hlt
    · exact Or.inl rfl
  calc
    #(Set.Iic α) ≤ #(insert α (Set.Iio α) : Set _) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #(Set.Iio α) + 1 := Cardinal.mk_insert_le
    _ ≤ κ + 1 := add_le_add (mk_Iio_succOrdIdx_le α) le_rfl
    _ = κ := by rw [Cardinal.add_eq_max hκ, max_eq_left (one_le_aleph0.trans hκ)]

/-- Under `CH` (`𝔠 = Order.succ ℵ₀`), there exists a universal pairing function
`N : SuccOrdIdx ℵ₀ → SuccOrdIdx ℵ₀ → ℕ` witnessing every countable partial function
`ψ : Set.Iio γ → ℕ` at some `b ≥ γ`. -/
theorem exists_universal_pairing (hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0})) :
    ∃ N : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
      ∀ (γ : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (ψ : Set.Iio γ → ℕ),
        ∃ b : SuccOrdIdx (ℵ₀ : Cardinal.{0}), γ ≤ b ∧
          ∀ (α : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (hα : α < γ), N α b = ψ ⟨α, hα⟩ := by
  classical
  let Ω₁ := SuccOrdIdx (ℵ₀ : Cardinal.{0})
  let T := Σ γ : Ω₁, (Set.Iio γ → ℕ)
  have hΩ₁ : #Ω₁ = Order.succ (ℵ₀ : Cardinal.{0}) := mk_succOrdIdx ℵ₀
  have hΩ₁inf : (ℵ₀ : Cardinal.{0}) ≤ #Ω₁ := hΩ₁ ▸ Order.le_succ ℵ₀
  have hTle : #T ≤ #Ω₁ := by
    have hfib : ∀ γ : Ω₁, #(Set.Iio γ → ℕ) ≤ Order.succ (ℵ₀ : Cardinal.{0}) := fun γ ↦ by
      rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
      calc
        (ℵ₀ : Cardinal.{0}) ^ #(Set.Iio γ) ≤ (ℵ₀ : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_left Cardinal.aleph0_ne_zero (mk_Iio_succOrdIdx_le γ)
        _ ≤ ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
        _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0})) := by
          rw [← Cardinal.power_mul]
        _ = 𝔠 := by rw [Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0]
        _ = Order.succ (ℵ₀ : Cardinal.{0}) := hCH
    calc
      #T = Cardinal.sum (fun γ : Ω₁ ↦ #(Set.Iio γ → ℕ)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Ω₁ ↦ Order.succ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ hfib
      _ = #Ω₁ * Order.succ (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = #Ω₁ * #Ω₁ := by rw [hΩ₁]
      _ = #Ω₁ := Cardinal.mul_eq_self hΩ₁inf
  have hΩ₁ne : Nonempty Ω₁ := by
    rw [← Cardinal.mk_ne_zero_iff, hΩ₁]
    exact (lt_of_lt_of_le Cardinal.aleph0_pos (Order.le_succ ℵ₀)).ne'
  have : Nonempty T := ⟨⟨hΩ₁ne.some, fun _ ↦ 0⟩⟩
  obtain ⟨enum, henum⟩ := exists_surj_of_le_mk hTle
  have hstep : ∀ (δ : Ω₁) (rec : ∀ ζ : Ω₁, ζ < δ → Ω₁),
      ∃ b : Ω₁, (enum δ).1 < b ∧ ∀ (ζ : Ω₁) (hζ : ζ < δ), rec ζ hζ < b := by
    intro δ rec
    let S : Set Ω₁ := insert (enum δ).1 (range fun ζ : Set.Iio δ ↦ rec ζ.val ζ.property)
    have hSle : #S ≤ (ℵ₀ : Cardinal.{0}) := by
      calc
        #S ≤ #(range fun ζ : Set.Iio δ ↦ rec ζ.val ζ.property) + 1 := Cardinal.mk_insert_le
        _ ≤ #(Set.Iio δ) + 1 := add_le_add Cardinal.mk_range_le le_rfl
        _ ≤ ℵ₀ + 1 := add_le_add (mk_Iio_succOrdIdx_le δ) le_rfl
        _ = ℵ₀ := by rw [Cardinal.add_eq_max le_rfl, max_eq_left one_le_aleph0]
    obtain ⟨b, hb⟩ := exists_strict_upper_bound_succOrdIdx le_rfl hSle
    exact ⟨b, hb _ (mem_insert _ _), fun ζ hζ ↦ hb _ (Or.inr ⟨⟨ζ, hζ⟩, rfl⟩)⟩
  let β : Ω₁ → Ω₁ := WellFounded.fix (wellFounded_lt (α := Ω₁)) fun δ rec ↦ (hstep δ rec).choose
  have hβ_spec : ∀ δ : Ω₁, (enum δ).1 < β δ ∧ ∀ ζ : Ω₁, ζ < δ → β ζ < β δ := fun δ ↦ by
    have hEq : β δ = (hstep δ fun ζ _ ↦ β ζ).choose := by
      dsimp only [β]; rw [WellFounded.fix_eq]
    rw [hEq]
    exact (hstep δ fun ζ _ ↦ β ζ).choose_spec
  have hβ_strictMono : StrictMono β := fun ζ δ hlt ↦ (hβ_spec δ).2 ζ hlt
  let evalP : T → Ω₁ → ℕ := fun p α ↦ if h : α < p.1 then p.2 ⟨α, h⟩ else 0
  let N : Ω₁ → Ω₁ → ℕ := fun α b ↦ if h : ∃ δ : Ω₁, β δ = b then evalP (enum h.choose) α else 0
  refine ⟨N, fun γ ψ ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := henum ⟨γ, ψ⟩
  refine ⟨β δ, ?_, fun α hα ↦ ?_⟩
  · have hlt := (hβ_spec δ).1
    rw [hδ] at hlt
    exact hlt.le
  · have hex : ∃ δ' : Ω₁, β δ' = β δ := ⟨δ, rfl⟩
    have hch : hex.choose = δ := hβ_strictMono.injective hex.choose_spec
    change (if h : ∃ δ' : Ω₁, β δ' = β δ then evalP (enum h.choose) α else 0) = ψ ⟨α, hα⟩
    rw [dite_eq_left hex, hch, hδ]
    simp only [evalP, dite_eq_left hα]

/-- Under `GCH`, there exist a pairing `N : SuccOrdIdx ℵ₀ → SuccOrdIdx ℵ₀ → ℕ` and a family
`g : SuccOrdIdx 𝔠 → SuccOrdIdx ℵ₀ → ℕ` satisfying the Hausdorff bound
`min (g ξ a) (g ξ b) ≤ N a b` for `a < b` and the domination bound
`#{ξ | ∀ a, g ξ a ≤ h a} ≤ 𝔠` for every `h : SuccOrdIdx ℵ₀ → ℕ`. -/
theorem exists_dominating_family (hGCH : GCH.{0}) :
    ∃ (N : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ)
      (g : SuccOrdIdx (𝔠 : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ),
      (∀ ξ a b, a < b → min (g ξ a) (g ξ b) ≤ N a b) ∧
      (∀ h : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
        #{ξ : SuccOrdIdx (𝔠 : Cardinal.{0}) | ∀ a, g ξ a ≤ h a} ≤ (𝔠 : Cardinal.{0})) := by
  classical
  let Ω₁ := SuccOrdIdx (ℵ₀ : Cardinal.{0})
  let Ω₂ := SuccOrdIdx (𝔠 : Cardinal.{0})
  have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  have hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.two_power_aleph0.symm.trans (hGCH ℵ₀ le_rfl)
  have h2c : (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) = Order.succ (𝔠 : Cardinal.{0}) :=
    hGCH 𝔠 hc_inf
  have hΩ₁ : #Ω₁ = (𝔠 : Cardinal.{0}) := (mk_succOrdIdx ℵ₀).trans hCH.symm
  have hΩ₂ : #Ω₂ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := (mk_succOrdIdx 𝔠).trans h2c.symm
  obtain ⟨N, hN⟩ := exists_universal_pairing hCH
  -- Enumerate all functions `Ω₁ → ℕ` by `Ω₂`.
  have hFnLe : #(Ω₁ → ℕ) ≤ #Ω₂ := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id, hΩ₁, hΩ₂]
    calc
      (ℵ₀ : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})
          ≤ ((2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0})) ^ (𝔠 : Cardinal.{0}) :=
        Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
      _ = (2 : Cardinal.{0}) ^ ((ℵ₀ : Cardinal.{0}) * (𝔠 : Cardinal.{0})) := by
        rw [← Cardinal.power_mul]
      _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
        rw [Cardinal.mul_eq_right hc_inf hc_inf Cardinal.aleph0_ne_zero]
  obtain ⟨allFns, hallFns⟩ := exists_surj_of_le_mk hFnLe
  -- Construct `g ξ` independently for each `ξ : Ω₂`.
  have hrow : ∀ ξ : Ω₂, ∃ gξ : Ω₁ → ℕ,
      (∀ a b, a < b → min (gξ a) (gξ b) ≤ N a b) ∧
      (∀ η : Ω₂, η < ξ → ∃ a : Ω₁, allFns η a < gξ a) := by
    intro ξ
    by_cases hne : (Set.Iio ξ).Nonempty
    · have : Nonempty (Set.Iio ξ) := hne.to_subtype
      have hIioLe : #(Set.Iio ξ) ≤ #Ω₁ := (mk_Iio_succOrdIdx_le ξ).trans hΩ₁.symm.le
      obtain ⟨f, hf⟩ := exists_surj_of_le_mk hIioLe
      have hrecStep : ∀ (δ : Ω₁) (rec : ∀ ζ : Ω₁, ζ < δ → Ω₁ × ℕ),
          ∃ p : Ω₁ × ℕ,
            (∀ (ζ : Ω₁) (hζ : ζ < δ), (rec ζ hζ).1 < p.1) ∧
            (∀ (ζ : Ω₁) (hζ : ζ < δ),
              (∀ (ζ₁ ζ₂ : Ω₁) (h₁ : ζ₁ < δ) (h₂ : ζ₂ < δ),
                (rec ζ₁ h₁).1 = (rec ζ₂ h₂).1 → ζ₁ = ζ₂) →
              N (rec ζ hζ).1 p.1 = (rec ζ hζ).2) ∧
            p.2 = allFns (f δ).val p.1 + 1 := by
        intro δ rec
        let prev : Set Ω₁ := range fun ζ : Set.Iio δ ↦ (rec ζ.val ζ.property).1
        have hprevLe : #prev ≤ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.mk_range_le.trans (mk_Iio_succOrdIdx_le δ)
        obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx le_rfl hprevLe
        let ψ : Set.Iio γ → ℕ := fun x ↦
          if h : ∃ ζ : Set.Iio δ, (rec ζ.val ζ.property).1 = x.val
          then (rec h.choose.val h.choose.property).2 else 0
        obtain ⟨b, hγb, hbN⟩ := hN γ ψ
        refine ⟨(b, allFns (f δ).val b + 1), fun ζ hζ ↦ (hγ _ ⟨⟨ζ, hζ⟩, rfl⟩).trans_le hγb,
          fun ζ hζ hinj ↦ ?_, rfl⟩
        have hlt : (rec ζ hζ).1 < γ := hγ _ ⟨⟨ζ, hζ⟩, rfl⟩
        rw [hbN _ hlt]
        have hex : ∃ ζ' : Set.Iio δ, (rec ζ'.val ζ'.property).1 = (rec ζ hζ).1 :=
          ⟨⟨ζ, hζ⟩, rfl⟩
        change (if h : ∃ ζ' : Set.Iio δ, (rec ζ'.val ζ'.property).1 = (rec ζ hζ).1
          then (rec h.choose.val h.choose.property).2 else 0) = (rec ζ hζ).2
        rw [dite_eq_left hex]
        have hEq : hex.choose = ⟨ζ, hζ⟩ :=
          Subtype.ext (hinj _ _ hex.choose.property hζ hex.choose_spec)
        simp only [hEq]
      let seq : Ω₁ → Ω₁ × ℕ :=
        WellFounded.fix (wellFounded_lt (α := Ω₁)) fun δ rec ↦ (hrecStep δ rec).choose
      have hseq_spec : ∀ δ : Ω₁,
          (∀ ζ, ζ < δ → (seq ζ).1 < (seq δ).1) ∧
          (∀ ζ, ζ < δ →
            (∀ ζ₁ ζ₂, ζ₁ < δ → ζ₂ < δ → (seq ζ₁).1 = (seq ζ₂).1 → ζ₁ = ζ₂) →
            N (seq ζ).1 (seq δ).1 = (seq ζ).2) ∧
          (seq δ).2 = allFns (f δ).val (seq δ).1 + 1 := fun δ ↦ by
        have hEq : seq δ = (hrecStep δ fun ζ _ ↦ seq ζ).choose := by
          dsimp only [seq]; rw [WellFounded.fix_eq]
        rw [hEq]
        exact (hrecStep δ fun ζ _ ↦ seq ζ).choose_spec
      have hα_strictMono : StrictMono (fun δ ↦ (seq δ).1) := fun ζ δ hlt ↦ (hseq_spec δ).1 ζ hlt
      let gξ : Ω₁ → ℕ := fun a ↦
        if h : ∃ δ : Ω₁, (seq δ).1 = a then (seq h.choose).2 else 0
      have hgξ_val : ∀ δ : Ω₁, gξ (seq δ).1 = (seq δ).2 := fun δ ↦ by
        have hex : ∃ δ' : Ω₁, (seq δ').1 = (seq δ).1 := ⟨δ, rfl⟩
        have hch : hex.choose = δ := hα_strictMono.injective hex.choose_spec
        change (if h : ∃ δ' : Ω₁, (seq δ').1 = (seq δ).1 then (seq h.choose).2 else 0) = (seq δ).2
        rw [dite_eq_left hex, hch]
      refine ⟨gξ, fun a b hab ↦ ?_, fun η hη ↦ ?_⟩
      · by_cases ha : ∃ ζ : Ω₁, (seq ζ).1 = a
        · by_cases hb : ∃ δ : Ω₁, (seq δ).1 = b
          · rcases ha with ⟨ζ, rfl⟩
            rcases hb with ⟨δ, rfl⟩
            have hζδ : ζ < δ := hα_strictMono.lt_iff_lt.mp hab
            rw [hgξ_val ζ]
            have hNval : N (seq ζ).1 (seq δ).1 = (seq ζ).2 :=
              (hseq_spec δ).2.1 ζ hζδ fun _ _ _ _ h ↦ hα_strictMono.injective h
            rw [hNval]
            exact min_le_left _ _
          · have hgb : gξ b = 0 := dite_eq_right_iff.mpr fun h ↦ (hb h).elim
            rw [hgb, Nat.min_zero]
            exact Nat.zero_le _
        · have hga : gξ a = 0 := dite_eq_right_iff.mpr fun h ↦ (ha h).elim
          rw [hga, Nat.zero_min]
          exact Nat.zero_le _
      · obtain ⟨δ, hδ⟩ := hf ⟨η, hη⟩
        refine ⟨(seq δ).1, ?_⟩
        rw [hgξ_val δ, (hseq_spec δ).2.2, hδ]
        exact Nat.lt_succ_self _
    · refine ⟨fun _ ↦ 0, fun _ _ _ ↦ by simp, fun η hη ↦ (hne ⟨η, hη⟩).elim⟩
  choose g hgH hgD using hrow
  refine ⟨N, g, hgH, fun h ↦ ?_⟩
  obtain ⟨η, hη⟩ := hallFns h
  have hsub : {ξ : Ω₂ | ∀ a : Ω₁, g ξ a ≤ h a} ⊆ Set.Iic η := by
    intro ξ hξ
    by_contra hnot
    have hlt : η < ξ := lt_of_not_ge hnot
    obtain ⟨a, ha⟩ := hgD ξ η hlt
    rw [hη] at ha
    exact not_lt_of_ge (hξ a) ha
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (mk_Iic_succOrdIdx_le hc_inf η)

/-- Chosen universal pairing `N` under `GCH`. -/
noncomputable def fcPairing (hGCH : GCH.{0}) :
    SuccOrdIdx (ℵ₀ : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ :=
  (exists_dominating_family hGCH).choose

/-- Chosen dominating family `g` under `GCH`. -/
noncomputable def fcDomFam (hGCH : GCH.{0}) :
    SuccOrdIdx (𝔠 : Cardinal.{0}) → SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ :=
  (exists_dominating_family hGCH).choose_spec.choose

theorem fcDomFam_spec (hGCH : GCH.{0}) :
    (∀ ξ a b, a < b → min (fcDomFam hGCH ξ a) (fcDomFam hGCH ξ b) ≤ fcPairing hGCH a b) ∧
    (∀ h : SuccOrdIdx (ℵ₀ : Cardinal.{0}) → ℕ,
      #{ξ : SuccOrdIdx (𝔠 : Cardinal.{0}) | ∀ a, fcDomFam hGCH ξ a ≤ h a} ≤
        (𝔠 : Cardinal.{0})) :=
  (exists_dominating_family hGCH).choose_spec.choose_spec

/-- A first-countable Hausdorff space of cardinality `2 ^ 𝔠` with `c = d = w = 2 ^ 𝔠` and
`L = 𝔠` under `GCH`, witnessing the unique residual Q-IV profile `(2, 2, 2, 1, 0, 2)`. -/
structure FirstCountableCMaxL (hGCH : GCH.{0}) : Type where
  /-- Point in `Ω₁ ⊕ Ω₂`. -/
  val : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ⊕ SuccOrdIdx (𝔠 : Cardinal.{0})

namespace FirstCountableCMaxL

variable {hGCH : GCH.{0}}

/-- Basic open neighborhood of `⟨Sum.inl a⟩` at level `n : ℕ`. -/
def basicNbhd (hGCH : GCH.{0}) (a : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (n : ℕ) :
    Set (FirstCountableCMaxL hGCH) :=
  {x | x.val = Sum.inl a ∨ ∃ ξ : SuccOrdIdx (𝔠 : Cardinal.{0}),
    x.val = Sum.inr ξ ∧ n < fcDomFam hGCH ξ a}

theorem basicNbhd_mono {a : SuccOrdIdx (ℵ₀ : Cardinal.{0})} {m n : ℕ} (hmn : m ≤ n) :
    basicNbhd hGCH a n ⊆ basicNbhd hGCH a m := by
  rintro x (hx | ⟨ξ, hx, hlt⟩)
  · exact Or.inl hx
  · exact Or.inr ⟨ξ, hx, lt_of_le_of_lt hmn hlt⟩

instance : TopologicalSpace (FirstCountableCMaxL hGCH) where
  IsOpen U := ∀ a : SuccOrdIdx (ℵ₀ : Cardinal.{0}), ⟨Sum.inl a⟩ ∈ U →
    ∃ n : ℕ, basicNbhd hGCH a n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ a ha := by
    obtain ⟨n₁, hn₁⟩ := h₁ a ha.1
    obtain ⟨n₂, hn₂⟩ := h₂ a ha.2
    exact ⟨max n₁ n₂, fun x hx ↦
      ⟨hn₁ (basicNbhd_mono (le_max_left n₁ n₂) hx),
       hn₂ (basicNbhd_mono (le_max_right n₁ n₂) hx)⟩⟩
  isOpen_sUnion S hS a ha := by
    rcases mem_sUnion.mp ha with ⟨U, hUS, haU⟩
    obtain ⟨n, hn⟩ := hS U hUS a haU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {U : Set (FirstCountableCMaxL hGCH)} :
    IsOpen U ↔ ∀ a : SuccOrdIdx (ℵ₀ : Cardinal.{0}), ⟨Sum.inl a⟩ ∈ U →
      ∃ n : ℕ, basicNbhd hGCH a n ⊆ U := Iff.rfl

theorem isOpen_singleton_inr (ξ : SuccOrdIdx (𝔠 : Cardinal.{0})) :
    IsOpen ({⟨Sum.inr ξ⟩} : Set (FirstCountableCMaxL hGCH)) := by
  rw [isOpen_iff]
  intro a ha
  cases congrArg val ha

theorem isOpen_basicNbhd (a : SuccOrdIdx (ℵ₀ : Cardinal.{0})) (n : ℕ) :
    IsOpen (basicNbhd hGCH a n) := by
  rw [isOpen_iff]
  intro b hb
  rcases hb with hEq | ⟨_, hEq, _⟩
  · have hba : b = a := Sum.inl.inj hEq
    subst hba
    exact ⟨n, Subset.rfl⟩
  · cases hEq

instance : T2Space (FirstCountableCMaxL hGCH) where
  t2 x y hne := by
    rcases x with ⟨a | ξ⟩ <;> rcases y with ⟨b | η⟩
    · have hab : a ≠ b := fun h ↦ hne (by rw [h])
      rcases lt_or_gt_of_ne hab with hlt | hgt
      · refine ⟨basicNbhd hGCH a (fcPairing hGCH a b), basicNbhd hGCH b (fcPairing hGCH a b),
          isOpen_basicNbhd a _, isOpen_basicNbhd b _, Or.inl rfl, Or.inl rfl, ?_⟩
        rw [Set.disjoint_left]
        rintro z (hza | ⟨ζ, hzζ, hlt1⟩) (hzb | ⟨ζ', hzζ', hlt2⟩)
        · exact hab (Sum.inl.inj (hza.symm.trans hzb))
        · exact absurd (hza.symm.trans hzζ') (by simp)
        · exact absurd (hzb.symm.trans hzζ) (by simp)
        · have hζ : ζ = ζ' := Sum.inr.inj (hzζ.symm.trans hzζ')
          subst hζ
          have hle := (fcDomFam_spec hGCH).1 ζ a b hlt
          exact not_lt_of_ge hle (lt_min hlt1 hlt2)
      · refine ⟨basicNbhd hGCH a (fcPairing hGCH b a), basicNbhd hGCH b (fcPairing hGCH b a),
          isOpen_basicNbhd a _, isOpen_basicNbhd b _, Or.inl rfl, Or.inl rfl, ?_⟩
        rw [Set.disjoint_left]
        rintro z (hza | ⟨ζ, hzζ, hlt1⟩) (hzb | ⟨ζ', hzζ', hlt2⟩)
        · exact hab (Sum.inl.inj (hza.symm.trans hzb))
        · exact absurd (hza.symm.trans hzζ') (by simp)
        · exact absurd (hzb.symm.trans hzζ) (by simp)
        · have hζ : ζ = ζ' := Sum.inr.inj (hzζ.symm.trans hzζ')
          subst hζ
          have hle := (fcDomFam_spec hGCH).1 ζ b a hgt
          exact not_lt_of_ge hle (lt_min hlt2 hlt1)
    · refine ⟨basicNbhd hGCH a (fcDomFam hGCH η a), {⟨Sum.inr η⟩},
        isOpen_basicNbhd a _, isOpen_singleton_inr η, Or.inl rfl, rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro z (hza | ⟨ζ, hzζ, hlt⟩) hzη
      · rw [mem_singleton_iff.mp hzη] at hza; cases hza
      · rw [mem_singleton_iff.mp hzη] at hzζ
        have hζη : ζ = η := (Sum.inr.inj hzζ).symm
        subst hζη
        exact lt_irrefl _ hlt
    · refine ⟨{⟨Sum.inr ξ⟩}, basicNbhd hGCH b (fcDomFam hGCH ξ b),
        isOpen_singleton_inr ξ, isOpen_basicNbhd b _, rfl, Or.inl rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro z hzξ (hzb | ⟨ζ, hzζ, hlt⟩)
      · rw [mem_singleton_iff.mp hzξ] at hzb; cases hzb
      · rw [mem_singleton_iff.mp hzξ] at hzζ
        have hζξ : ζ = ξ := (Sum.inr.inj hzζ).symm
        subst hζξ
        exact lt_irrefl _ hlt
    · refine ⟨{⟨Sum.inr ξ⟩}, {⟨Sum.inr η⟩},
        isOpen_singleton_inr ξ, isOpen_singleton_inr η, rfl, rfl, ?_⟩
      rw [Set.disjoint_singleton]
      exact hne

theorem mk_inr_eq (hGCH : GCH.{0}) :
    #(SuccOrdIdx (𝔠 : Cardinal.{0})) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  (mk_succOrdIdx 𝔠).trans (hGCH 𝔠 Cardinal.aleph0_lt_continuum.le).symm

theorem mk_inl_eq (hGCH : GCH.{0}) :
    #(SuccOrdIdx (ℵ₀ : Cardinal.{0})) = (𝔠 : Cardinal.{0}) :=
  (mk_succOrdIdx ℵ₀).trans ((hGCH ℵ₀ le_rfl).symm.trans Cardinal.two_power_aleph0)

instance infinite : Infinite (FirstCountableCMaxL hGCH) := by
  have : Infinite (SuccOrdIdx (𝔠 : Cardinal.{0})) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_inr_eq hGCH]
    exact Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  exact Infinite.of_injective (fun ξ ↦ (⟨Sum.inr ξ⟩ : FirstCountableCMaxL hGCH))
    fun _ _ h ↦ Sum.inr.inj (congrArg val h)

theorem card_eq : card (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  rw [card_eq_mk]
  have e : FirstCountableCMaxL hGCH ≃
      (SuccOrdIdx (ℵ₀ : Cardinal.{0}) ⊕ SuccOrdIdx (𝔠 : Cardinal.{0})) :=
    ⟨val, FirstCountableCMaxL.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    mk_inl_eq hGCH, mk_inr_eq hGCH,
    Cardinal.add_eq_max Cardinal.aleph0_lt_continuum.le, max_eq_right (Cardinal.cantor _).le]

theorem character_eq : character (FirstCountableCMaxL hGCH) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  rintro ⟨a | ξ⟩
  · refine ⟨range (basicNbhd hGCH a), ?_, ?_,
      Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isOpen_basicNbhd a n, Or.inl rfl⟩
    · intro U hUopen haU
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hUopen) a haU
      exact ⟨basicNbhd hGCH a n, ⟨n, rfl⟩, hn⟩
  · refine ⟨{{⟨Sum.inr ξ⟩}}, ?_, ?_, by rw [Cardinal.mk_singleton]; exact one_le_aleph0⟩
    · intro U hU
      rw [mem_singleton_iff.mp hU]
      exact ⟨isOpen_singleton_inr ξ, rfl⟩
    · intro U _ hξU
      exact ⟨{⟨Sum.inr ξ⟩}, rfl, singleton_subset_iff.mpr hξU⟩

theorem two_pow_continuum_le_cellularity :
    (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ≤ cellularity (FirstCountableCMaxL hGCH) := by
  let f : SuccOrdIdx (𝔠 : Cardinal.{0}) → Set (FirstCountableCMaxL hGCH) :=
    fun ξ ↦ {⟨Sum.inr ξ⟩}
  have hinj : Injective f := fun ξ η h ↦ by
    have hmem : (⟨Sum.inr ξ⟩ : FirstCountableCMaxL hGCH) ∈ f η := h ▸ rfl
    exact Sum.inr.inj (congrArg val (mem_singleton_iff.mp hmem))
  calc
    (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) = #(SuccOrdIdx (𝔠 : Cardinal.{0})) :=
      (mk_inr_eq hGCH).symm
    _ = #(range f) := (Cardinal.mk_range_eq f hinj).symm
    _ ≤ cellularity (FirstCountableCMaxL hGCH) := by
      refine mk_le_cellularity (U := range f) ?_ ?_
      · rintro _ ⟨ξ, rfl⟩; exact ⟨isOpen_singleton_inr ξ, singleton_nonempty _⟩
      · rintro _ ⟨ξ, rfl⟩ _ ⟨η, rfl⟩ hne
        change Disjoint ({FirstCountableCMaxL.mk (Sum.inr ξ)} : Set (FirstCountableCMaxL hGCH))
          ({FirstCountableCMaxL.mk (Sum.inr η)} : Set (FirstCountableCMaxL hGCH))
        rw [Set.disjoint_singleton]
        intro hEq; exact hne (congrArg f (Sum.inr.inj (congrArg val hEq)))

theorem cellularity_eq :
    cellularity (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_card _).trans card_eq.le) two_pow_continuum_le_cellularity

theorem density_eq :
    density (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
  le_antisymm ((density_le_card _).trans card_eq.le)
    (two_pow_continuum_le_cellularity.trans (cellularity_le_density _))

theorem weight_eq :
    weight (FirstCountableCMaxL hGCH) = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) := by
  refine le_antisymm ?_
    (two_pow_continuum_le_cellularity.trans
      ((cellularity_le_density _).trans (density_le_weight _)))
  calc
    weight (FirstCountableCMaxL hGCH)
        ≤ max (card (FirstCountableCMaxL hGCH)) (character (FirstCountableCMaxL hGCH)) :=
      weight_le_max_card_character _
    _ = max ((2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) ℵ₀ := by rw [card_eq, character_eq]
    _ = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) :=
      max_eq_left (Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le)

theorem lindelofDegree_eq : lindelofDegree (FirstCountableCMaxL hGCH) = (𝔠 : Cardinal.{0}) := by
  have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_lt_continuum.le
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff hc_inf]
    intro 𝒰 h𝒰open h𝒰cov
    classical
    choose covA hcovA𝒰 hcovAmem using fun a : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ↦
      mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨Sum.inl a⟩ : FirstCountableCMaxL hGCH))
    choose h hh using fun a : SuccOrdIdx (ℵ₀ : Cardinal.{0}) ↦
      (isOpen_iff.mp (h𝒰open (covA a) (hcovA𝒰 a))) a (hcovAmem a)
    let R : Set (SuccOrdIdx (𝔠 : Cardinal.{0})) := {ξ | ∀ a, fcDomFam hGCH ξ a ≤ h a}
    have hRle : #R ≤ (𝔠 : Cardinal.{0}) := (fcDomFam_spec hGCH).2 h
    choose covR hcovR𝒰 hcovRmem using fun ξ : R ↦
      mem_sUnion.mp (h𝒰cov.symm ▸ mem_univ (⟨Sum.inr ξ.val⟩ : FirstCountableCMaxL hGCH))
    refine ⟨range covA ∪ range covR, ?_, ?_, ?_⟩
    · rintro U (⟨a, rfl⟩ | ⟨ξ, rfl⟩)
      · exact hcovA𝒰 a
      · exact hcovR𝒰 ξ
    · have h1 : #(range covA) ≤ (𝔠 : Cardinal.{0}) :=
        Cardinal.mk_range_le.trans (mk_inl_eq hGCH).le
      have h2 : #(range covR) ≤ (𝔠 : Cardinal.{0}) := Cardinal.mk_range_le.trans hRle
      calc
        #(range covA ∪ range covR : Set _) ≤ #(range covA) + #(range covR) :=
          Cardinal.mk_union_le _ _
        _ ≤ 𝔠 + 𝔠 := add_le_add h1 h2
        _ = 𝔠 := by rw [Cardinal.add_eq_max hc_inf, max_self]
    · ext ⟨a | ξ⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨covA a, Or.inl ⟨a, rfl⟩, hcovAmem a⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        by_cases hξR : ξ ∈ R
        · exact ⟨covR ⟨ξ, hξR⟩, Or.inr ⟨⟨ξ, hξR⟩, rfl⟩, hcovRmem ⟨ξ, hξR⟩⟩
        · have hex : ∃ a, h a < fcDomFam hGCH ξ a := by
            by_contra hall; push Not at hall; exact hξR hall
          obtain ⟨a, ha⟩ := hex
          exact ⟨covA a, Or.inl ⟨a, rfl⟩, hh a (Or.inr ⟨ξ, rfl, ha⟩)⟩
  · by_contra hlt
    push Not at hlt
    have hCH : (𝔠 : Cardinal.{0}) = Order.succ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.two_power_aleph0.symm.trans (hGCH ℵ₀ le_rfl)
    have hL0 : lindelofDegree (FirstCountableCMaxL hGCH) ≤ (ℵ₀ : Cardinal.{0}) :=
      Order.lt_succ_iff.mp (hCH ▸ hlt)
    have hcard_le : card (FirstCountableCMaxL hGCH) ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
        (character_eq (hGCH := hGCH)).le hL0
    rw [card_eq] at hcard_le
    exact not_lt_of_ge hcard_le (Cardinal.cantor 𝔠)

end FirstCountableCMaxL

/-- GCH witness to `(2, 2, 2, 1, 0, 2)`:
`FirstCountableCMaxL hGCH` realizes `(2 ^ 𝔠, 2 ^ 𝔠, 2 ^ 𝔠, 𝔠, ℵ₀, 2 ^ 𝔠)` under `GCH`. -/
theorem classicSixVec_firstCountableCMaxL (hGCH : GCH.{0}) :
    classicSixVec (FirstCountableCMaxL hGCH) =
      ![(2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}), (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}), (𝔠 : Cardinal.{0}), (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, FirstCountableCMaxL.cellularity_eq, FirstCountableCMaxL.density_eq,
      FirstCountableCMaxL.weight_eq, FirstCountableCMaxL.lindelofDegree_eq,
      FirstCountableCMaxL.character_eq, FirstCountableCMaxL.card_eq]

end TopologyByExample.Cardinals

end

end _Consolidated_006
