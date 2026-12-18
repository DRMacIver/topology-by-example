/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
public import TopologyByExample.Theorems.SparseTwin083
public import Mathlib.Tactic.Linter.HaveILetI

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
  simp only [ordOf, ofOrd, OrderIso.symm_apply_apply]

@[simp]
theorem ofOrd_ordOf {κ : Cardinal.{0}} (α : SuccOrdIdx κ) :
    ofOrd (ordOf α) (ordOf_lt α) = α := by
  simp only [ofOrd, ordOf, Subtype.coe_eta, OrderIso.apply_symm_apply]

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
  simp only [ordOfK, ofOrdK, OrderIso.symm_apply_apply]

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
    ext y; simp only [mem_ofPred_eq, mem_univ, and_true]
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
    have h1 : (1 : Ordinal.{0}).card ≤ κ := by simpa only [
        Ordinal.card_one] using one_le_aleph0.trans hκ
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
      simp only [hjne, decide_false]
    have hR : @dite _ (j ∈ Fβ) (Classical.propDecidable _)
        (fun hj ↦ (ordEquivCyl hκ rβ).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ β i
          | Sum.inr _ => true) = true := by
      split_ifs
      simp only [Equiv.apply_symm_apply, j]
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
      simp only [hjne, decide_false]
    have hL : @dite _ (j ∈ Fα) (Classical.propDecidable _)
        (fun hj ↦ (ordEquivCyl hκ rα).2 ⟨j, hj⟩)
        (fun _ ↦ match outSplitEquiv hκ j with
          | Sum.inl (i, _) => succOrdToCantorRaw hκ α i
          | Sum.inr _ => true) = true := by
      split_ifs
      simp only [Equiv.apply_symm_apply, j]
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
          ext f; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, V]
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
      ext h; simp only [Finset.mem_union, mem_ofPred_eq, mem_iInter, mem_preimage,
          mem_singleton_iff, V]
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
      simpa only [hi', ↓reduceIte, f] using hEq
  have h2 : (⟨β⟩ : FinalSegCantor κ hκ) ∈ (u t₂).val :=
    hFg (u t₂) ⟨β⟩ ((le_max_right _ _).trans hβge) fun i hi ↦ by
      have hi' : i ∈ t₂.val := hu t₂ ▸ hi
      have hEq := hβV i (Finset.mem_union_right _ hi')
      by_cases hi1 : i ∈ t₁.val
      · have hiR : i ∈ R := by rw [← hdelta]; exact Finset.mem_inter.mpr ⟨hi1, hi'⟩
        have hR := congrFun heqR ⟨i, hiR⟩
        simpa only [hi1, ↓reduceIte, hR, resR, f] using hEq
      · simpa only [hi1, ↓reduceIte, f] using hEq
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
      · rw [← ordOf_le_iff, ordOf_ofOrd]; simp only [ordOfK_ofOrdK, Std.le_refl, α]
      · rw [finalSegCantorMap_of_lt hκ hy]; simp only [decide_true, α]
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
      rw [finalSegCantorMap_of_lt hκ hlt₁, hof]; simp only [decide_true]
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
    · rw [← ordOf_le_iff]; simp only [ordOf_ofOrd, zero_le, x₀]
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
        ext f; simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage,
            mem_singleton_iff, cyl]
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
        | zero => simp only [CharP.cast_eq_zero, power_zero, one_le_aleph0.trans hκ]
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
  simp only [hi, ↓reduceDIte, cyl]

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
    ext f; simp only [mem_ofPred_eq, BaireSpace.cyl, Order.lt_one_iff, forall_eq]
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
    simp only [finalSegBaireMap, ne_eq, mem_ofPred_eq, hof, Equiv.apply_symm_apply,
        dite_eq_left hlt, cell, α]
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
      · rw [← ordOf_le_iff, ordOf_ofOrd]; simp only [ordOfK_ofOrdK, Std.le_refl, α]
      · simp only [finalSegBaireMap, ne_eq, dite_eq_left hy, α]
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
      simp only [finalSegBaireMap, hof, ne_eq, dite_eq_left hlt₁]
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
  apply toFun_injective; funext α; simp only [flip, Bool.not_not]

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
    · left; have := congrArg flip h; simpa only [flip_flip] using this.symm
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
      simp only [h1, decide_false, h2, f, g]
    · classical
      simp only [lt_self_iff_false, decide_false, f]
    · classical
      simp only [decide_true, g]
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
        simp only [h2, decide_false, g]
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
        simp only [lt_self_iff_false, decide_false]
      change @decide (α < β) (Classical.propDecidable _) =
        @decide (β < β) (Classical.propDecidable _) at hval
      rw [h1, h2] at hval; cases hval
    · have hval := congrFun (congrArg LexCube.toFun h) α
      have h1 : @decide (α < α) (Classical.propDecidable _) = false := by
        classical
        simp only [lt_self_iff_false, decide_false]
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
        · simp only [hle, ↓reduceDIte]
        · change (if h : β ≤ α then f.toFun β else false) = f.toFun β
          rw [dite_eq_right hle]
          exact (hF β (not_le.mp hle)).symm
      · refine ⟨⟨α, true, c, fun β ↦ f.toFun β.val⟩, ?_⟩
        apply congrArg toLex
        refine Prod.ext (LexCube.toFun_injective (funext fun β ↦ ?_)) rfl
        by_cases hle : β ≤ α
        · simp only [hle, ↓reduceDIte]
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
                      simpa only [OrderIso.symm_apply_apply] using hle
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
        · have := congrArg LexCube.flip hEq; simpa only [ge_iff_le,
            LexCube.flip_flip] using this.symm.le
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
