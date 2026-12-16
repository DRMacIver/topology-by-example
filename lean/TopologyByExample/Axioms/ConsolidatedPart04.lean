/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Axioms.ConsolidatedPart03
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Forcing.ConsolidatedPart06
public import TopologyByExample.Forcing.Constructible.DiamondStat
public import TopologyByExample.Forcing.ConsolidatedPart08
public import TopologyByExample.Forcing.Examples.OCAModel
public import TopologyByExample.Forcing.Examples.SuslinNSVModel
public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

/-!
# `TopologyByExample.Axioms.ConsolidatedPart04`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Axioms.Independence.DiamondStat
section _Consolidated_001

/-!
# Diamond for stationary systems: faithfulness and independence

The forcing library formalizes Fleissner's diamond for stationary systems at every regular
uncountable cardinal by the closed first-order sentence `diamondStatSentence`, equivalent in every
transitive model `M` of ZFC to `DiamondStatIn M`
(`TopologyByExample.Forcing.Constructible.DiamondStat`). Elsewhere in `TopologyByExample`, the same
principle is stated on Mathlib's `Cardinal.{0}` as
`TopologyByExample.OrdinalCombinatorics.DiamondForStationarySystems`
(`TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner`).

This file proves that the two agree in the ambient universe `Set.univ : Set ZFSet.{0}`:

* `isRegularUncountableIn_univ_iff`: `IsRegularUncountableIn Set.univ x` iff `x = κ.ord.toZFSet`
  for a regular uncountable cardinal `κ : Cardinal.{0}`.
* `isClubInAt_univ_iff` and `isStationaryInAt_univ_iff`: `IsClubInAt` and `IsStationaryInAt` at
  `κ.ord.toZFSet` agree with Mathlib's `IsClub` and `IsStationary` on `κ.ord.ToType`.
* `diamondStatIn_univ_iff` and `satisfies_diamondStatSentence_univ_iff`:
  `Satisfies Set.univ diamondStatSentence ↔ DiamondForStationarySystems`.
* `diamondStatIn_implies_diamondIn`: in every transitive model `M`, `DiamondStatIn M` implies
  `DiamondIn M` (at `κ = aleph1In M`, coding subsets of `ω₁` as `{0, 1}`-valued functions).
* `diamondForStationarySystemsIndependentOfZFC`: `IndependentOfZFC DiamondForStationarySystems`,
  witnessed by Model 1 (`L`, `exists_ctm_diamondStat`) and Model 2 (Cohen forcing,
  `exists_ctm_not_diamond`).
* `model1DiamondStatConsistentWithZFC`: joint consistency of `DiamondForStationarySystems` with
  `CH` and `Diamond` in Model 1 (`L`).

What these bundles certify is the independence of the set-theoretic sentence `diamondStatSentence`.
They do not certify the independence of any statement merely proved in Lean from
`DiamondForStationarySystems` (see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-! ### Regular uncountable cardinals, clubs, and stationary sets in `Set.univ` -/

private theorem noMaxOrder_card_ord_toType {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) < κ) :
    NoMaxOrder κ.ord.ToType := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκ.le
  refine ⟨fun a => ?_⟩
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm a : Ordinal.{0})
  have ho : o < κ.ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.mpr (Order.lt_succ o)

/-- For any uncountable cardinal `κ : Cardinal.{0}`, `IsClubInAt κ.ord.toZFSet` agrees with
Mathlib's `IsClub` on `κ.ord.ToType`. -/
theorem isClubInAt_univ_iff {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) < κ)
    {C : Set κ.ord.ToType} :
    IsClubInAt κ.ord.toZFSet (setEquivSubset κ.ord C : ZFSet.{0}) ↔ IsClub C := by
  have : NoMaxOrder κ.ord.ToType := noMaxOrder_card_ord_toType hκ
  rw [IsClubInAt, and_iff_right (setEquivSubset κ.ord C).property,
    isClub_iff, dirSupClosed_iff_forall_isCofinal_Iio,
    and_comm (a := ∀ a, (∃ b, b < a) → _)]
  refine and_congr ?_ ?_
  · constructor
    · intro h a
      obtain ⟨β, hβ, hαβ⟩ := h _ (toZFSetOrderIso κ.ord a).property
      obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.mp hβ
      exact ⟨b, hb, (toZFSetOrderIso_mem_iff.mp hαβ).le⟩
    · intro h α hα
      obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
      obtain ⟨a', ha'⟩ := exists_gt a
      obtain ⟨b, hb, hab⟩ := h a'
      exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.mpr hb,
        toZFSetOrderIso_mem_iff.mpr (ha'.trans_le hab)⟩
  · constructor
    · intro h a ⟨b₀, hb₀⟩ hcof
      refine toZFSetOrderIso_mem_setEquivSubset_iff.mp (h _ (toZFSetOrderIso κ.ord a).property
        (fun he => (toZFSetOrderIso_eq_empty_iff.mp he).not_lt hb₀) fun β hβ => ?_)
      obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.mp hβ
      obtain ⟨c, hc, hbc, hca⟩ := hcof b hb
      exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.mpr hc, toZFSetOrderIso_mem_iff.mpr hbc,
        toZFSetOrderIso_mem_iff.mpr hca⟩
    · intro h α hα hne hcof
      obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
      refine toZFSetOrderIso_mem_setEquivSubset_iff.mpr (h a ?_ fun b hb => ?_)
      · by_contra hmin
        exact hne (toZFSetOrderIso_eq_empty_iff.mpr
          (isMin_iff_forall_not_lt.mpr fun b hb => hmin ⟨b, hb⟩))
      · obtain ⟨γ, hγ, hbγ, hγa⟩ := hcof _ (toZFSetOrderIso_mem_iff.mpr hb)
        obtain ⟨c, hc, rfl⟩ := mem_setEquivSubset.mp hγ
        exact ⟨c, hc, toZFSetOrderIso_mem_iff.mp hbγ, toZFSetOrderIso_mem_iff.mp hγa⟩

/-- For any uncountable cardinal `κ : Cardinal.{0}`, `IsStationaryInAt Set.univ κ.ord.toZFSet`
agrees with Mathlib's `IsStationary` on `κ.ord.ToType`. -/
theorem isStationaryInAt_univ_iff {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) < κ)
    {S : Set κ.ord.ToType} :
    IsStationaryInAt (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet
      (setEquivSubset κ.ord S : ZFSet.{0}) ↔ IsStationary S := by
  rw [IsStationaryInAt, and_iff_right (setEquivSubset κ.ord S).property]
  constructor
  · intro h D hD
    obtain ⟨α, hαS, hαD⟩ := h _ (Set.mem_univ _) ((isClubInAt_univ_iff hκ).mpr hD)
    obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.mp hαS
    exact ⟨a, ha, toZFSetOrderIso_mem_setEquivSubset_iff.mp hαD⟩
  · intro h C _ hC
    have hCsub : C ⊆ κ.ord.toZFSet := hC.1
    let D : Set κ.ord.ToType := (setEquivSubset κ.ord).symm ⟨C, hCsub⟩
    have hDclub : IsClub D := by
      refine (isClubInAt_univ_iff hκ).mp ?_
      rwa [coe_setEquivSubset_symm]
    obtain ⟨a, haS, haD⟩ := h hDclub
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.mpr haS, mem_setEquivSubset_symm.mp haD⟩

private theorem omega_mem_toZFSet_ord_iff {κ : Cardinal.{0}} :
    ZFSet.omega.{0} ∈ κ.ord.toZFSet ↔ (ℵ₀ : Cardinal.{0}) < κ := by
  rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_mem_toZFSet_iff,
    ← Cardinal.ord_aleph0, Cardinal.ord_lt_ord]

private theorem isCardinalIn_univ_iff {x : ZFSet.{0}} :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) x ↔
      ∃ κ : Cardinal.{0}, x = κ.ord.toZFSet := by
  constructor
  · rintro ⟨hxOrd, hmin⟩
    refine ⟨ZFSet.card x, ?_⟩
    have hrank : x.rank.toZFSet = x := hxOrd.toZFSet_rank_eq
    have hordEq : x.rank = (ZFSet.card x).ord := by
      refine le_antisymm ?_ ?_
      · by_contra hlt
        push Not at hlt
        have hmem : (ZFSet.card x).ord.toZFSet ∈ x := by
          have h1 := Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
          rwa [hrank] at h1
        refine hmin _ hmem ?_
        rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Cardinal.card_ord]
      · have hcard : x.rank.card = ZFSet.card x := by
          rw [← Ordinal.card_toZFSet, hrank]
        exact hcard ▸ Cardinal.ord_card_le x.rank
    rw [← hordEq, hrank]
  · rintro ⟨κ, rfl⟩
    refine ⟨ZFSet.isOrdinal_toZFSet κ.ord, fun α hα hinj => ?_⟩
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
      Cardinal.card_ord] at hinj
    exact (Cardinal.lt_ord.mp ho).not_ge hinj

private theorem isRegular_iff_bounded_zfFunc {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) < κ) :
    κ.IsRegular ↔
      ∀ δ ∈ κ.ord.toZFSet, ∀ f : ZFSet.{0}, ZFSet.IsFunc δ κ.ord.toZFSet f →
        ∃ β ∈ κ.ord.toZFSet, ∀ ξ ∈ δ, apply f ξ ∈ β := by
  constructor
  · intro hreg δ hδ f hf
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hδ
    let g : o.ToType → κ.ord.ToType := fun i =>
      (toZFSetOrderIso κ.ord).symm
        ⟨apply f (toZFSetOrderIso o i : ZFSet.{0}),
         apply_mem_codomain hf (toZFSetOrderIso o i).property⟩
    have hcard : #(Set.range g) < Order.cof κ.ord.ToType := by
      rw [Ordinal.cof_toType, hreg.cof_ord]
      exact (Cardinal.mk_range_le.trans_eq (Cardinal.mk_toType o)).trans_lt (Cardinal.lt_ord.mp ho)
    have hnotCof : ¬ IsCofinal (Set.range g) := fun hcof =>
      hcard.not_ge (Order.cof_le hcof)
    rw [IsCofinal] at hnotCof
    push Not at hnotCof
    obtain ⟨b, hb⟩ := hnotCof
    refine ⟨(toZFSetOrderIso κ.ord b : ZFSet.{0}), (toZFSetOrderIso κ.ord b).property,
      fun ξ hξ => ?_⟩
    obtain ⟨i, rfl⟩ := exists_toZFSetOrderIso_eq hξ
    have hlt : g i < b := hb (g i) ⟨i, rfl⟩
    have hmem := toZFSetOrderIso_mem_iff.mpr hlt
    rwa [coe_toZFSetOrderIso_symm] at hmem
  · intro hbd
    refine ⟨hκ.le, ?_⟩
    by_contra hlt
    push Not at hlt
    obtain ⟨S₀, hS₀cof, hS₀card⟩ := Order.exists_cof_eq κ.ord.ToType
    have hS₀lt : #S₀ < κ := by rwa [hS₀card, Ordinal.cof_toType]
    let δ : Ordinal.{0} := (#S₀).ord
    have hδLt : δ < κ.ord := Cardinal.ord_lt_ord.mpr hS₀lt
    have hEqCard : #δ.ToType = #S₀ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
    obtain ⟨e⟩ := Cardinal.eq.mp hEqCard
    let F : ZFSet.{0} := funGraph δ.toZFSet fun x =>
      (toZFSetOrderIso κ.ord (e ((toZFSetOrderIso δ).symm x)).val : ZFSet.{0})
    have hFFunc : ZFSet.IsFunc δ.toZFSet κ.ord.toZFSet F :=
      isFunc_funGraph fun _ => (toZFSetOrderIso κ.ord _).property
    obtain ⟨β, hβ, hβbd⟩ := hbd δ.toZFSet (Ordinal.toZFSet_mem_toZFSet_iff.mpr hδLt) F hFFunc
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    obtain ⟨c, hcS₀, hbc⟩ := hS₀cof b
    let i : δ.ToType := e.symm ⟨c, hcS₀⟩
    have h1 := hβbd (toZFSetOrderIso δ i : ZFSet.{0}) (toZFSetOrderIso δ i).property
    rw [apply_funGraph _ (toZFSetOrderIso δ i).property, OrderIso.symm_apply_apply] at h1
    simp only [i, Equiv.apply_symm_apply, toZFSetOrderIso_mem_iff] at h1
    exact hbc.not_gt h1

/-- In the ambient universe `Set.univ : Set ZFSet.{0}`, `IsRegularUncountableIn Set.univ x` holds
iff `x = κ.ord.toZFSet` for a regular uncountable cardinal `κ : Cardinal.{0}`. -/
theorem isRegularUncountableIn_univ_iff {x : ZFSet.{0}} :
    IsRegularUncountableIn (Set.univ : Set ZFSet.{0}) x ↔
      ∃ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) < κ ∧ κ.IsRegular ∧ x = κ.ord.toZFSet := by
  constructor
  · rintro ⟨hCard, hOm, hReg⟩
    obtain ⟨κ, rfl⟩ := isCardinalIn_univ_iff.mp hCard
    have hκ : (ℵ₀ : Cardinal.{0}) < κ := omega_mem_toZFSet_ord_iff.mp hOm
    refine ⟨κ, hκ, (isRegular_iff_bounded_zfFunc hκ).mpr
      fun δ hδ f hf => hReg δ hδ f (Set.mem_univ _) hf, rfl⟩
  · rintro ⟨κ, hκ, hReg, rfl⟩
    exact ⟨isCardinalIn_univ_iff.mpr ⟨κ, rfl⟩, omega_mem_toZFSet_ord_iff.mpr hκ,
      fun δ hδ f _ hf => (isRegular_iff_bounded_zfFunc hκ).mp hReg δ hδ f hf⟩

/-! ### Coding functions, stationary systems, and guessing sequences on `κ.ord.ToType` -/

/-- Code a Lean function `f : κ.ord.ToType → κ.ord.ToType` as a `ZFSet` function in
`funsIn Set.univ κ.ord.toZFSet κ.ord.toZFSet`. -/
def codeOrdFun (κ : Cardinal.{0}) (f : κ.ord.ToType → κ.ord.ToType) : ZFSet.{0} :=
  funGraph κ.ord.toZFSet fun x =>
    (toZFSetOrderIso κ.ord (f ((toZFSetOrderIso κ.ord).symm x)) : ZFSet.{0})

theorem isFunc_codeOrdFun (κ : Cardinal.{0}) (f : κ.ord.ToType → κ.ord.ToType) :
    ZFSet.IsFunc κ.ord.toZFSet κ.ord.toZFSet (codeOrdFun κ f) :=
  isFunc_funGraph fun _ => (toZFSetOrderIso κ.ord _).property

theorem codeOrdFun_mem_funsIn (κ : Cardinal.{0}) (f : κ.ord.ToType → κ.ord.ToType) :
    codeOrdFun κ f ∈ funsIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet κ.ord.toZFSet :=
  (mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mpr ⟨Set.mem_univ _, isFunc_codeOrdFun κ f⟩

@[simp]
theorem apply_codeOrdFun (κ : Cardinal.{0}) (f : κ.ord.ToType → κ.ord.ToType) (a : κ.ord.ToType) :
    apply (codeOrdFun κ f) (toZFSetOrderIso κ.ord a : ZFSet.{0}) =
      (toZFSetOrderIso κ.ord (f a) : ZFSet.{0}) := by
  rw [codeOrdFun, apply_funGraph _ (toZFSetOrderIso κ.ord a).property, OrderIso.symm_apply_apply]

/-- Decode a `ZFSet` function `F : κ.ord.toZFSet → κ.ord.toZFSet` back to a Lean function
`κ.ord.ToType → κ.ord.ToType`. -/
def decodeOrdFun (κ : Cardinal.{0}) (F : ZFSet.{0})
    (hF : ZFSet.IsFunc κ.ord.toZFSet κ.ord.toZFSet F) (a : κ.ord.ToType) : κ.ord.ToType :=
  (toZFSetOrderIso κ.ord).symm
    ⟨apply F (toZFSetOrderIso κ.ord a : ZFSet.{0}),
     apply_mem_codomain hF (toZFSetOrderIso κ.ord a).property⟩

theorem codeOrdFun_decodeOrdFun {κ : Cardinal.{0}} {F : ZFSet.{0}}
    (hF : ZFSet.IsFunc κ.ord.toZFSet κ.ord.toZFSet F) :
    codeOrdFun κ (decodeOrdFun κ F hF) = F := by
  have hFun := isFunction_of_isFunc hF
  ext p
  constructor
  · intro hp
    obtain ⟨⟨x, hx⟩, rfl⟩ := ZFSet.mem_range.mp hp
    have hval : (toZFSetOrderIso κ.ord
        (decodeOrdFun κ F hF ((toZFSetOrderIso κ.ord).symm ⟨x, hx⟩)) : ZFSet.{0}) =
        apply F x := by
      dsimp only [decodeOrdFun]
      rw [coe_toZFSetOrderIso_symm]
      simp only [coe_toZFSetOrderIso_symm]
    dsimp only
    rw [hval]
    exact pair_apply_mem hFun ((dom_eq_of_isFunc hF).symm ▸ hx)
  · intro hp
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    have hy : apply F x = y := apply_eq_of_mem hFun hp
    refine pair_mem_funGraph.mpr ⟨hx, ?_⟩
    dsimp only [decodeOrdFun]
    rw [coe_toZFSetOrderIso_symm]
    simp only [coe_toZFSetOrderIso_symm, hy]

@[simp]
theorem decodeOrdFun_codeOrdFun {κ : Cardinal.{0}} (f : κ.ord.ToType → κ.ord.ToType) :
    decodeOrdFun κ (codeOrdFun κ f) (isFunc_codeOrdFun κ f) = f := by
  funext a
  dsimp only [decodeOrdFun]
  apply toZFSetOrderIso_injective
  rw [coe_toZFSetOrderIso_symm]
  exact apply_codeOrdFun κ f a

theorem codeOrdFun_injective (κ : Cardinal.{0}) : Function.Injective (codeOrdFun κ) := by
  intro f₁ f₂ h
  funext a
  have h1 := congrArg (fun F => apply F (toZFSetOrderIso κ.ord a : ZFSet.{0})) h
  rw [apply_codeOrdFun, apply_codeOrdFun] at h1
  exact toZFSetOrderIso_injective h1

/-- Code a guessing sequence `g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType)` as a `ZFSet`
function on `κ.ord.toZFSet`. -/
def codeGuessSeq (κ : Cardinal.{0})
    (g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType)) : ZFSet.{0} :=
  funGraph κ.ord.toZFSet fun x =>
    let α := (toZFSetOrderIso κ.ord).symm x
    funGraph x.val fun y =>
      let β := (toZFSetOrderIso κ.ord).symm
        ⟨y.val, (ZFSet.isOrdinal_toZFSet κ.ord).isTransitive _ x.property y.property⟩
      have hβα : β < α := by
        rw [← toZFSetOrderIso_mem_iff]
        dsimp only [β, α]
        rw [coe_toZFSetOrderIso_symm, coe_toZFSetOrderIso_symm]
        exact y.property
      (toZFSetOrderIso κ.ord (g α ⟨β, hβα⟩) : ZFSet.{0})

theorem apply_codeGuessSeq_isFunc (κ : Cardinal.{0})
    (g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType))
    {α : ZFSet.{0}} (hα : α ∈ κ.ord.toZFSet) :
    ZFSet.IsFunc α κ.ord.toZFSet (apply (codeGuessSeq κ g) α) := by
  rw [codeGuessSeq, apply_funGraph _ hα]
  exact isFunc_funGraph fun _ => (toZFSetOrderIso κ.ord _).property

theorem isFunc_codeGuessSeq (κ : Cardinal.{0})
    (g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType)) :
    ZFSet.IsFunc κ.ord.toZFSet
      (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0})
        (ZFSet.prod κ.ord.toZFSet κ.ord.toZFSet))
      (codeGuessSeq κ g) := by
  refine isFunc_funGraph fun x => ?_
  rw [mem_powersetIn_univ]
  intro p hp
  obtain ⟨⟨y, hy⟩, rfl⟩ := ZFSet.mem_range.mp hp
  exact ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.isOrdinal_toZFSet κ.ord).isTransitive _ x.property hy,
     (toZFSetOrderIso κ.ord _).property⟩

theorem restrict_codeOrdFun_eq_apply_codeGuessSeq_iff (κ : Cardinal.{0})
    (f : κ.ord.ToType → κ.ord.ToType)
    (g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType))
    (α : κ.ord.ToType) :
    restrict (codeOrdFun κ f) (toZFSetOrderIso κ.ord α : ZFSet.{0}) =
      apply (codeGuessSeq κ g) (toZFSetOrderIso κ.ord α : ZFSet.{0}) ↔
      ∀ β : Set.Iio α, f β.val = g α β := by
  have hfFunc := isFunc_codeOrdFun κ f
  have hResFunc : ZFSet.IsFunc (toZFSetOrderIso κ.ord α : ZFSet.{0}) κ.ord.toZFSet
      (restrict (codeOrdFun κ f) (toZFSetOrderIso κ.ord α : ZFSet.{0})) := by
    refine ⟨fun p hp => ?_, fun x hx => ?_⟩
    · obtain ⟨hpF, x, hx, y, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hfFunc.1 hpF)).2⟩
    · obtain ⟨y, hy, hu⟩ := hfFunc.2 x (toZFSetOrderIso_subset α hx)
      exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩
  have hGAppFunc := apply_codeGuessSeq_isFunc κ g (toZFSetOrderIso κ.ord α).property
  constructor
  · intro heq ⟨β, hβα⟩
    have hβMem : (toZFSetOrderIso κ.ord β : ZFSet.{0}) ∈ (toZFSetOrderIso κ.ord α : ZFSet.{0}) :=
      toZFSetOrderIso_mem_iff.mpr hβα
    have h1 := congrArg (fun h => apply h (toZFSetOrderIso κ.ord β : ZFSet.{0})) heq
    have hLHS : apply (restrict (codeOrdFun κ f) (toZFSetOrderIso κ.ord α : ZFSet.{0}))
        (toZFSetOrderIso κ.ord β : ZFSet.{0}) = (toZFSetOrderIso κ.ord (f β) : ZFSet.{0}) := by
      rw [apply_eq_of_mem (isFunction_of_isFunc hResFunc)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
          ((dom_eq_of_isFunc hfFunc).symm ▸ (toZFSetOrderIso κ.ord β).property),
          _, hβMem, _, rfl⟩), apply_codeOrdFun]
    have hRHS : apply (apply (codeGuessSeq κ g) (toZFSetOrderIso κ.ord α : ZFSet.{0}))
        (toZFSetOrderIso κ.ord β : ZFSet.{0}) =
        (toZFSetOrderIso κ.ord (g α ⟨β, hβα⟩) : ZFSet.{0}) := by
      rw [codeGuessSeq, apply_funGraph _ (toZFSetOrderIso κ.ord α).property,
        apply_funGraph _ hβMem]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
      have hgDep : ∀ (a : κ.ord.ToType) (ha : a = α) (hβa : β < a),
          g a ⟨β, hβa⟩ = g α ⟨β, hβα⟩ := by
        rintro _ rfl _; rfl
      exact congrArg (fun z => (toZFSetOrderIso κ.ord z : ZFSet.{0}))
        (hgDep _ (OrderIso.symm_apply_apply _ α) _)
    rw [hLHS, hRHS] at h1
    exact toZFSetOrderIso_injective h1
  · intro hfg
    rw [← funGraph_apply_eq hResFunc, ← funGraph_apply_eq hGAppFunc]
    congr 1
    funext ⟨x, hx⟩
    obtain ⟨β, hβα, rfl⟩ := mem_toZFSetOrderIso_iff.mp hx
    have hLHS : apply (restrict (codeOrdFun κ f) (toZFSetOrderIso κ.ord α : ZFSet.{0}))
        (toZFSetOrderIso κ.ord β : ZFSet.{0}) = (toZFSetOrderIso κ.ord (f β) : ZFSet.{0}) := by
      rw [apply_eq_of_mem (isFunction_of_isFunc hResFunc)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
          ((dom_eq_of_isFunc hfFunc).symm ▸ (toZFSetOrderIso κ.ord β).property),
          _, hx, _, rfl⟩), apply_codeOrdFun]
    have hRHS : apply (apply (codeGuessSeq κ g) (toZFSetOrderIso κ.ord α : ZFSet.{0}))
        (toZFSetOrderIso κ.ord β : ZFSet.{0}) =
        (toZFSetOrderIso κ.ord (g α ⟨β, hβα⟩) : ZFSet.{0}) := by
      rw [codeGuessSeq, apply_funGraph _ (toZFSetOrderIso κ.ord α).property,
        apply_funGraph _ hx]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
      have hgDep : ∀ (a : κ.ord.ToType) (ha : a = α) (hβa : β < a),
          g a ⟨β, hβa⟩ = g α ⟨β, hβα⟩ := by
        rintro _ rfl _; rfl
      exact congrArg (fun z => (toZFSetOrderIso κ.ord z : ZFSet.{0}))
        (hgDep _ (OrderIso.symm_apply_apply _ α) _)
    rw [hLHS, hRHS, hfg ⟨β, hβα⟩]

/-! ### Faithfulness of `DiamondStatIn` and `diamondStatSentence` at `Set.univ` -/

/-- At any regular uncountable cardinal `κ : Cardinal.{0}`, `DiamondStatInAt Set.univ κ.ord.toZFSet`
agrees with `OrdinalCombinatorics.DiamondForStationarySystemsAt κ`. -/
theorem diamondStatInAt_univ_iff {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) < κ) :
    DiamondStatInAt (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet ↔
      DiamondForStationarySystemsAt κ := by
  constructor
  · intro hDS S hS
    let S_zf : ZFSet.{0} :=
      funGraph (funsIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet κ.ord.toZFSet) fun x =>
        let hF := ((mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mp x.property).2
        (setEquivSubset κ.ord (S (decodeOrdFun κ x.val hF)) : ZFSet.{0})
    have hS_app : ∀ f : κ.ord.ToType → κ.ord.ToType,
        apply S_zf (codeOrdFun κ f) = (setEquivSubset κ.ord (S f) : ZFSet.{0}) := fun f => by
      rw [apply_funGraph _ (codeOrdFun_mem_funsIn κ f)]
      simp only [decodeOrdFun_codeOrdFun]
    have hS_sys : IsStationarySystemIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet S_zf := by
      refine ⟨isFunc_funGraph fun _ => mem_powersetIn_univ.mpr (setEquivSubset κ.ord _).property,
        fun F hF => ?_, fun F₁ hF₁ F₂ hF₂ α hα hAgree => ?_⟩
      · have hFunc := ((mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mp hF).2
        rw [← codeOrdFun_decodeOrdFun hFunc, hS_app]
        exact (isStationaryInAt_univ_iff hκ).mpr (hS.stationary _)
      · have hFunc₁ := ((mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mp hF₁).2
        have hFunc₂ := ((mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mp hF₂).2
        obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
        rw [← codeOrdFun_decodeOrdFun hFunc₁, ← codeOrdFun_decodeOrdFun hFunc₂,
          hS_app, hS_app, toZFSetOrderIso_mem_setEquivSubset_iff,
          toZFSetOrderIso_mem_setEquivSubset_iff]
        refine hS.coherent _ _ a fun b hba => ?_
        have h1 := hAgree (toZFSetOrderIso κ.ord b : ZFSet.{0}) (toZFSetOrderIso_mem_iff.mpr hba)
        rw [← codeOrdFun_decodeOrdFun hFunc₁, ← codeOrdFun_decodeOrdFun hFunc₂,
          apply_codeOrdFun, apply_codeOrdFun] at h1
        exact toZFSetOrderIso_injective h1
    obtain ⟨g_zf, -, _, hgApp, hgStat⟩ := hDS S_zf (Set.mem_univ _) hS_sys
    let g : (α : κ.ord.ToType) → (Set.Iio α → κ.ord.ToType) := fun α ⟨β, hβα⟩ =>
      (toZFSetOrderIso κ.ord).symm
        ⟨apply (apply g_zf (toZFSetOrderIso κ.ord α : ZFSet.{0}))
          (toZFSetOrderIso κ.ord β : ZFSet.{0}),
         apply_mem_codomain (hgApp _ (toZFSetOrderIso κ.ord α).property)
          (toZFSetOrderIso_mem_iff.mpr hβα)⟩
    have hgEq : ∀ α : κ.ord.ToType,
        apply g_zf (toZFSetOrderIso κ.ord α : ZFSet.{0}) =
          apply (codeGuessSeq κ g) (toZFSetOrderIso κ.ord α : ZFSet.{0}) := fun α => by
      have h1 := hgApp _ (toZFSetOrderIso κ.ord α).property
      have h2 := apply_codeGuessSeq_isFunc κ g (toZFSetOrderIso κ.ord α).property
      rw [← funGraph_apply_eq h1, ← funGraph_apply_eq h2]
      congr 1
      funext ⟨x, hx⟩
      obtain ⟨β, hβα, rfl⟩ := mem_toZFSetOrderIso_iff.mp hx
      rw [codeGuessSeq, apply_funGraph _ (toZFSetOrderIso κ.ord α).property,
        apply_funGraph _ hx]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply, g, coe_toZFSetOrderIso_symm]
    refine ⟨g, fun f => ?_⟩
    have hstat := hgStat (codeOrdFun κ f) (codeOrdFun_mem_funsIn κ f)
    rw [sep_toZFSet_eq_setEquivSubset, isStationaryInAt_univ_iff hκ] at hstat
    refine hstat.mono fun α hα => ?_
    obtain ⟨h1, h2⟩ := hα
    rw [hS_app, toZFSetOrderIso_mem_setEquivSubset_iff] at h1
    rw [hgEq α, restrict_codeOrdFun_eq_apply_codeGuessSeq_iff] at h2
    exact ⟨h1, h2⟩
  · intro hDF S _ ⟨hSFunc, hSStat, hSCoh⟩
    let S' : (κ.ord.ToType → κ.ord.ToType) → Set κ.ord.ToType := fun f =>
      (setEquivSubset κ.ord).symm
        ⟨apply S (codeOrdFun κ f),
         mem_powersetIn_univ.mp (apply_mem_codomain hSFunc (codeOrdFun_mem_funsIn κ f))⟩
    have hS'_eq : ∀ f : κ.ord.ToType → κ.ord.ToType,
        (setEquivSubset κ.ord (S' f) : ZFSet.{0}) = apply S (codeOrdFun κ f) := fun f =>
      coe_setEquivSubset_symm _
    have hS'Sys : IsStationarySystem S' := by
      refine ⟨fun f => ?_, fun f₁ f₂ a hAgree => ?_⟩
      · refine (isStationaryInAt_univ_iff hκ).mp ?_
        rw [hS'_eq]
        exact hSStat (codeOrdFun κ f) (codeOrdFun_mem_funsIn κ f)
      · rw [← toZFSetOrderIso_mem_setEquivSubset_iff, ← toZFSetOrderIso_mem_setEquivSubset_iff,
          hS'_eq, hS'_eq]
        refine hSCoh _ (codeOrdFun_mem_funsIn κ f₁) _ (codeOrdFun_mem_funsIn κ f₂)
          (toZFSetOrderIso κ.ord a : ZFSet.{0}) (toZFSetOrderIso κ.ord a).property fun β hβ => ?_
        obtain ⟨b, hba, rfl⟩ := mem_toZFSetOrderIso_iff.mp hβ
        rw [apply_codeOrdFun, apply_codeOrdFun, hAgree b hba]
    obtain ⟨g, hgStat⟩ := hDF S' hS'Sys
    refine ⟨codeGuessSeq κ g, Set.mem_univ _, isFunc_codeGuessSeq κ g,
      fun α hα => apply_codeGuessSeq_isFunc κ g hα, fun F hF => ?_⟩
    have hFunc := ((mem_funsIn (Set.mem_univ _) (Set.mem_univ _)).mp hF).2
    rw [← codeOrdFun_decodeOrdFun hFunc, sep_toZFSet_eq_setEquivSubset,
      isStationaryInAt_univ_iff hκ]
    refine (hgStat (decodeOrdFun κ F hFunc)).mono fun α hα => ?_
    change (toZFSetOrderIso κ.ord α : ZFSet.{0}) ∈ apply S (codeOrdFun κ (decodeOrdFun κ F hFunc)) ∧
      restrict (codeOrdFun κ (decodeOrdFun κ F hFunc)) (toZFSetOrderIso κ.ord α : ZFSet.{0}) =
        apply (codeGuessSeq κ g) (toZFSetOrderIso κ.ord α : ZFSet.{0})
    rw [← hS'_eq, toZFSetOrderIso_mem_setEquivSubset_iff,
      restrict_codeOrdFun_eq_apply_codeGuessSeq_iff]
    exact hα

/-- `DiamondStatIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`OrdinalCombinatorics.DiamondForStationarySystems`. -/
theorem diamondStatIn_univ_iff :
    DiamondStatIn (Set.univ : Set ZFSet.{0}) ↔ DiamondForStationarySystems := by
  constructor
  · intro h κ hκ hReg
    exact (diamondStatInAt_univ_iff hκ).mp
      (h κ.ord.toZFSet (Set.mem_univ _) (isRegularUncountableIn_univ_iff.mpr ⟨κ, hκ, hReg, rfl⟩))
  · intro h x _ hReg
    obtain ⟨κ, hκ, hκReg, rfl⟩ := isRegularUncountableIn_univ_iff.mp hReg
    exact (diamondStatInAt_univ_iff hκ).mpr (h κ hκ hκReg)

/-- The sentence `diamondStatSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.DiamondForStationarySystems`. -/
theorem satisfies_diamondStatSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) diamondStatSentence.{0} ↔
      DiamondForStationarySystems :=
  satisfies_diamondStatSentence_iff.trans diamondStatIn_univ_iff

/-! ### `DiamondStatIn M → DiamondIn M` and ZFC independence -/

/-- In every transitive model `M`, `ω₁^M` is a regular uncountable cardinal in the sense of
`IsRegularUncountableIn`. -/
theorem isRegularUncountableIn_aleph1In {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsRegularUncountableIn M (aleph1In M) :=
  ⟨isRegularCardinalIn_aleph1In.1, omega_mem_aleph1In, isRegularCardinalIn_aleph1In.2.2⟩

private theorem diamondStat_indicator_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {A : ZFSet.{u}} (hAM : A ∈ M) :
    ∃ f ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) f ∧
      ∀ β ∈ aleph1In M, ZFSet.pair β ∅ ∈ f ↔ β ∈ A := by
  let w1 := aleph1In M
  have hω₁M : w1 ∈ M := aleph1In_mem
  have h0Mem : (∅ : ZFSet.{u}) ∈ w1 := omega_subset_aleph1In (zfNat_mem_omega 0)
  have h1Mem : (zfNat.{u} 1) ∈ w1 := omega_subset_aleph1In (zfNat_mem_omega 1)
  let f : ZFSet.{u} := ZFSet.sep (fun p =>
      ∃ β ∈ w1, (β ∈ A ∧ p = ZFSet.pair β ∅) ∨ (β ∉ A ∧ p = ZFSet.pair β (zfNat.{u} 1)))
    (ZFSet.prod w1 w1)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, (β ∈ ρ 2 ∧ ρ 0 = ZFSet.pair β (ρ 3)) ∨
          (β ∉ ρ 2 ∧ ρ 0 = ZFSet.pair β (ρ 4))) :=
      PureDelta0.bex 1
        ((((PureDelta0.mem 0 3).and (PureDelta0.isPair 0 4 1)).or
          (((PureDelta0.mem 0 3).not).and (PureDelta0.isPair 0 5 1))))
    have hDef := hRaw.toDefinable1 (M := M) [w1, A, ∅, zfNat.{u} 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω₁M
      · exact hAM
      · exact TransitiveModel.empty_mem M
      · exact TransitiveModel.trans hω₁M h1Mem)
    exact TransitiveModel.sep_mem_of_definable (hDef.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω₁M hω₁M)
  have hfFunc : ZFSet.IsFunc w1 w1 f := by
    refine ⟨fun _ hp => (ZFSet.mem_sep.mp hp).1, fun β hβ => ?_⟩
    by_cases hβA : β ∈ A
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, h0Mem⟩,
        β, hβ, Or.inl ⟨hβA, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, β', _, ⟨_, hpEq⟩ | ⟨hnot, hpEq⟩⟩ := ZFSet.mem_sep.mp hy
      · exact (ZFSet.pair_inj.mp hpEq).2
      · exact (hnot ((ZFSet.pair_inj.mp hpEq).1 ▸ hβA)).elim
    · refine ⟨zfNat.{u} 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, h1Mem⟩,
        β, hβ, Or.inr ⟨hβA, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, β', _, ⟨hmem, hpEq⟩ | ⟨_, hpEq⟩⟩ := ZFSet.mem_sep.mp hy
      · exact (hβA ((ZFSet.pair_inj.mp hpEq).1 ▸ hmem)).elim
      · exact (ZFSet.pair_inj.mp hpEq).2
  refine ⟨f, hfM, hfFunc, fun β hβ => ?_⟩
  constructor
  · intro hp
    obtain ⟨_, β', _, ⟨hmem, hpEq⟩ | ⟨_, hpEq⟩⟩ := ZFSet.mem_sep.mp hp
    · exact (ZFSet.pair_inj.mp hpEq).1 ▸ hmem
    · have h10 : (∅ : ZFSet.{u}) = zfNat.{u} 1 := (ZFSet.pair_inj.mp hpEq).2
      have h01 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
      exact (ZFSet.notMem_empty ∅ (h10 ▸ h01)).elim
  · intro hβA
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, h0Mem⟩, β, hβ, Or.inl ⟨hβA, rfl⟩⟩

private theorem diamondStat_extract_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    {g : ZFSet.{u}} (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (aleph1In M))) g) :
    ∃ D ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D ∧
      ∀ α ∈ aleph1In M, apply D α = ZFSet.sep (fun β => ZFSet.pair β ∅ ∈ apply g α) α := by
  let w1 := aleph1In M
  have hω₁M : w1 ∈ M := aleph1In_mem
  have hω₁Ord : ZFSet.IsOrdinal w1 := isOrdinal_aleph1In
  have hPowM : TransitiveModel.powersetIn M w1 ∈ M := TransitiveModel.powersetIn_mem hω₁M
  let D : ZFSet.{u} := ZFSet.sep (fun p => ∃ α ∈ w1, ∃ B ∈ TransitiveModel.powersetIn M w1,
      p = ZFSet.pair α B ∧
      (∀ β ∈ B, β ∈ α ∧ ∃ h ∈ ran g, ZFSet.pair α h ∈ g ∧ ZFSet.pair β ∅ ∈ h) ∧
      (∀ β ∈ α, (∃ h ∈ ran g, ZFSet.pair α h ∈ g ∧ ZFSet.pair β ∅ ∈ h) → β ∈ B))
    (ZFSet.prod w1 (TransitiveModel.powersetIn M w1))
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair α B ∧
          (∀ β ∈ B, β ∈ α ∧ ∃ h ∈ ran (ρ 3), ZFSet.pair α h ∈ ρ 3 ∧ ZFSet.pair β (ρ 4) ∈ h) ∧
          (∀ β ∈ α, (∃ h ∈ ran (ρ 3), ZFSet.pair α h ∈ ρ 3 ∧ ZFSet.pair β (ρ 4) ∈ h) →
            β ∈ B)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 3 0 7).and (PureDelta0.pair_mem 1 8 0))))).and
         (PureDelta0.ball 1 ((PureDelta0.bex_ran 6
          ((PureDelta0.pair_mem 3 0 7).and (PureDelta0.pair_mem 1 8 0))).imp
          (PureDelta0.mem 0 1))))))
    have hDef := hRaw.toDefinable1 (M := M)
      [w1, TransitiveModel.powersetIn M w1, g, ∅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω₁M
      · exact hPowM
      · exact hgM
      · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hDef.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω₁M hPowM)
  have hSliceM : ∀ α ∈ w1, ZFSet.sep (fun β => ZFSet.pair β ∅ ∈ apply g α) α ∈ M := fun α hα => by
    have hαM := TransitiveModel.trans hω₁M hα
    have hgaM : apply g α ∈ M := by
      have hp := pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((by rw [dom_eq_of_isFunc hgFunc]; exact hα) : α ∈ dom g)
      have hpM : ZFSet.pair α (apply g α) ∈ M := TransitiveModel.trans hgM hp
      exact TransitiveModel.trans (TransitiveModel.trans hpM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hDef := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [∅, apply g α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.empty_mem M
      · exact hgaM)
    exact TransitiveModel.sep_mem_of_definable (hDef.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hαM
  have hDFunc : ZFSet.IsFunc w1 (TransitiveModel.powersetIn M w1) D := by
    refine ⟨fun _ hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    let B := ZFSet.sep (fun β => ZFSet.pair β ∅ ∈ apply g α) α
    have hBPow : B ∈ TransitiveModel.powersetIn M w1 :=
      (TransitiveModel.mem_powersetIn hω₁M).mpr
        ⟨hSliceM α hα, fun β hβ => hω₁Ord.isTransitive _ hα (ZFSet.mem_sep.mp hβ).1⟩
    have hPairG : ZFSet.pair α (apply g α) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((by rw [dom_eq_of_isFunc hgFunc]; exact hα) : α ∈ dom g)
    have hExistsIff : ∀ β, (∃ h ∈ ran g, ZFSet.pair α h ∈ g ∧ ZFSet.pair β ∅ ∈ h) ↔
        ZFSet.pair β ∅ ∈ apply g α := fun β =>
      ⟨fun ⟨h, _, hαh, hβh⟩ => (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hαh) ▸ hβh,
       fun h => ⟨apply g α, mem_ran.mpr ⟨α, hPairG⟩, hPairG, h⟩⟩
    refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hBPow⟩,
      α, hα, B, hBPow, rfl,
      fun β hβ => let ⟨hβα, hβ0⟩ := ZFSet.mem_sep.mp hβ; ⟨hβα, (hExistsIff β).mpr hβ0⟩,
      fun β hβα hex => ZFSet.mem_sep.mpr ⟨hβα, (hExistsIff β).mp hex⟩⟩, fun B' hB' => ?_⟩
    obtain ⟨_, α', _, B'', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    ext β
    rw [ZFSet.mem_sep]
    exact ⟨fun h => let ⟨hβα, hex⟩ := h1 β h; ⟨hβα, (hExistsIff β).mp hex⟩,
      fun ⟨hβα, h0⟩ => h2 β hβα ((hExistsIff β).mpr h0)⟩
  refine ⟨D, hDM, hDFunc, fun α hα => ?_⟩
  let B := ZFSet.sep (fun β => ZFSet.pair β ∅ ∈ apply g α) α
  have hBPow : B ∈ TransitiveModel.powersetIn M w1 :=
    (TransitiveModel.mem_powersetIn hω₁M).mpr
      ⟨hSliceM α hα, fun β hβ => hω₁Ord.isTransitive _ hα (ZFSet.mem_sep.mp hβ).1⟩
  have hPairG : ZFSet.pair α (apply g α) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((by rw [dom_eq_of_isFunc hgFunc]; exact hα) : α ∈ dom g)
  have hMemD : ZFSet.pair α B ∈ D := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hBPow⟩, α, hα, B, hBPow, rfl,
     fun β hβ => let ⟨hβα, hβ0⟩ := ZFSet.mem_sep.mp hβ
       ⟨hβα, apply g α, mem_ran.mpr ⟨α, hPairG⟩, hPairG, hβ0⟩,
     fun β hβα ⟨h, _, hαh, hβh⟩ =>
       ZFSet.mem_sep.mpr ⟨hβα, (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hαh) ▸ hβh⟩⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hDFunc) hMemD

/-- In every transitive model `M`, Fleissner's `DiamondStatIn M` implies Jensen's `DiamondIn M`
(evaluating at `κ = ω₁^M` on the constant stationary system `S(f) = ω₁^M` and coding subsets of
`ω₁^M` by their `{0, 1}`-valued indicator functions). -/
theorem diamondStatIn_implies_diamondIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hDS : DiamondStatIn M) : DiamondIn M := by
  let w1 := aleph1In M
  have hω₁M : w1 ∈ M := aleph1In_mem
  have hω₁Ord : ZFSet.IsOrdinal w1 := isOrdinal_aleph1In
  have h0Mem : (∅ : ZFSet.{u}) ∈ w1 := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hFunsM : funsIn M w1 w1 ∈ M := funsIn_mem hω₁M hω₁M
  have hω₁Pow : w1 ∈ TransitiveModel.powersetIn M w1 :=
    (TransitiveModel.mem_powersetIn hω₁M).mpr ⟨hω₁M, fun _ hx => hx⟩
  let S : ZFSet.{u} := ZFSet.prod (funsIn M w1 w1) {w1}
  have hSM : S ∈ M := TransitiveModel.prod_mem hFunsM (TransitiveModel.singleton_mem hω₁M)
  have hSFunc : ZFSet.IsFunc (funsIn M w1 w1) (TransitiveModel.powersetIn M w1) S := by
    refine ⟨fun p hp => ?_, fun f hf =>
      ⟨w1, ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mpr rfl⟩,
       fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨f, hf, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hf, (ZFSet.mem_singleton.mp hy) ▸ hω₁Pow⟩
  have hSApp : ∀ f ∈ funsIn M w1 w1, apply S f = w1 := fun f hf =>
    apply_eq_of_mem (isFunction_of_isFunc hSFunc)
      (ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mpr rfl⟩)
  have hSStat : IsStationaryInAt M w1 w1 := by
    refine ⟨fun _ hx => hx, fun C _ hC => ?_⟩
    obtain ⟨β, hβC, _⟩ := hC.2.1 ∅ h0Mem
    exact ⟨β, hC.1 hβC, hβC⟩
  have hSSys : IsStationarySystemIn M w1 S :=
    ⟨hSFunc, fun f hf => by rw [hSApp f hf]; exact hSStat,
      fun f hf g hg α _ _ => by rw [hSApp f hf, hSApp g hg]⟩
  obtain ⟨g, hgM, hgFunc, _, hgStat⟩ := hDS w1 hω₁M isRegularUncountableIn_aleph1In S hSM hSSys
  obtain ⟨D, hDM, hDFunc, hDApp⟩ := diamondStat_extract_seq hgM hgFunc
  refine ⟨D, hDM, hDFunc, fun α hα => ?_, fun A hAPow => ?_⟩
  · rw [hDApp α hα]
    exact ZFSet.sep_subset
  · obtain ⟨hAM, _⟩ := (TransitiveModel.mem_powersetIn hω₁M).mp hAPow
    obtain ⟨f, hfM, hfFunc, hf0⟩ := diamondStat_indicator_exists hAM
    have hfMem : f ∈ funsIn M w1 w1 := (mem_funsIn hω₁M hω₁M).mpr ⟨hfM, hfFunc⟩
    have hstat := hgStat f hfMem
    refine ⟨ZFSet.sep_subset, fun C hCM hC => ?_⟩
    obtain ⟨α, hαSep, hαC⟩ := hstat.2 C hCM ⟨hC.1, hC.2.1, hC.2.2⟩
    obtain ⟨hαω₁, _, hResEq⟩ := ZFSet.mem_sep.mp hαSep
    refine ⟨α, ZFSet.mem_sep.mpr ⟨hαω₁, ?_⟩, hαC⟩
    rw [hDApp α hαω₁]
    ext β
    rw [ZFSet.mem_sep, ZFSet.mem_inter, ← hResEq, mem_restrict]
    constructor
    · rintro ⟨hβα, hpF, _⟩
      exact ⟨(hf0 β (hω₁Ord.isTransitive _ hαω₁ hβα)).mp hpF, hβα⟩
    · rintro ⟨hβA, hβα⟩
      exact ⟨hβα, (hf0 β (hω₁Ord.isTransitive _ hαω₁ hβα)).mpr hβA, β, hβα, ∅, rfl⟩

/-- **ZFC independence of Fleissner's diamond for stationary systems**: the sentence
`diamondStatSentence`, which in `ZFSet.{0}` says `OrdinalCombinatorics.DiamondForStationarySystems`,
holds in Model 1 (`L`) and fails in Model 2 (Cohen forcing). -/
def diamondForStationarySystemsIndependentOfZFC :
    IndependentOfZFC DiamondForStationarySystems where
  sentence := diamondStatSentence.{0}
  isSentence := isSentence_diamondStatSentence
  faithful := satisfies_diamondStatSentence_univ_iff
  model := let ⟨M, _, _, hSat⟩ := exists_ctm_diamondStat.{0}; ⟨M, hSat⟩
  model_not := by
    obtain ⟨M, hNotD⟩ := exists_ctm_not_diamond.{0}
    exact ⟨M, fun hSat => hNotD (diamondStatIn_implies_diamondIn
      (satisfies_diamondStatSentence_iff.mp hSat))⟩

/-- **Model 1 (`L`) joint consistency with `DiamondForStationarySystems`**: `CH`, `Diamond`, and
`DiamondForStationarySystems` hold simultaneously in the constructible model `L`. -/
def model1DiamondStatConsistentWithZFC :
    ConsistentWithZFC
      (Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ Diamond ∧ DiamondForStationarySystems) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    (diamondIndependentOfZFC.toConsistentWithZFC.and
      diamondForStationarySystemsIndependentOfZFC.toConsistentWithZFC
        (by
          obtain ⟨M, hAx, _, hDSSat⟩ := exists_ctm_diamondStat.{0}
          exact ⟨M, satisfies_diamondSentence_iff.mpr (diamondIn_of_satisfies_axL hAx), hDSSat⟩))
    (by
      obtain ⟨M, hAx, _, hDSSat⟩ := exists_ctm_diamondStat.{0}
      exact ⟨M, satisfies_chSentence_iff.mpr (gchIn_implies_chIn (gchIn_of_satisfies_axL hAx)),
        satisfies_diamondSentence_iff.mpr (diamondIn_of_satisfies_axL hAx), hDSSat⟩)

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Axioms.Independence.DiamondStatGch
section _Consolidated_002

/-!
# Joint consistency of diamond for stationary systems with GCH

Fleissner's diamond for stationary systems (`DiamondForStationarySystems`) and the Generalized
Continuum Hypothesis (`TopologyByExample.Cardinals.GCH`) both hold in the constructible model
(Model 1, `L`): `exists_ctm_diamondStat` supplies a countable transitive model of `V = L` in which
`diamondStatSentence` holds, and `gchIn_of_satisfies_axL` gives GCH there.

* `diamondStatGchConsistentWithZFC :
    ConsistentWithZFC (DiamondForStationarySystems ∧ Cardinals.GCH.{0})`.

The bundle certifies that a closed first-order sentence of set theory, which in the ambient
universe says exactly the stated Lean proposition, holds in a countable transitive model of ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- **Model 1 (`L`)**: `DiamondForStationarySystems` and `GCH` hold together. -/
def diamondStatGchConsistentWithZFC :
    ConsistentWithZFC (DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :=
  diamondForStationarySystemsIndependentOfZFC.toConsistentWithZFC.and
    Cardinals.gchConsistentWithZFC
    (by
      obtain ⟨M, hAx, _, hDSSat⟩ := exists_ctm_diamondStat.{0}
      exact ⟨M, hDSSat, satisfies_gchSentence_iff.mpr (gchIn_of_satisfies_axL hAx)⟩)

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Axioms.Independence.NSVTower
section _Consolidated_003

/-!
# NSV ccc towers: faithfulness, independence, and Model 6 joint consistency

The forcing library expresses the Nyikos–Soukup–Veličković tower principle (`NSV`) by the closed
first-order sentence `existsNSVTowerSentence` (`ExistsNSVTowerIn M`), and proves its full
syntactic independence of ZFC using Model 6 (`exists_ctm_model6_nsv_ma_aleph1`, where `MA(ℵ₁)` and
`NSV` hold together) and Model 8 (`exists_ctm_model8_oca_aleph1_ma_aleph1`, where `OCA(ℵ₁)` and
`MA(ℵ₁)` hold and `NSV` fails). Elsewhere `NSV` is the Lean proposition
`TopologyByExample.OrdinalCombinatorics.ExistsNSVTower`.

This file proves that the two agree in the ambient universe `Set.univ : Set ZFSet.{0}`
(`existsNSVTowerIn_univ_iff`), yielding:

* `existsNSVTowerIndependentOfZFC`: `IndependentOfZFC OrdinalCombinatorics.ExistsNSVTower`;
* `model6MAAndNSVConsistentWithZFC`: `ConsistentWithZFC (MartinsAxiomKappa (Cardinal.aleph 1) ∧
  OrdinalCombinatorics.ExistsNSVTower)` witnessed by Model 6.

What these bundles certify is the consistency or independence of the set-theoretic sentences; they
do not certify the independence of any statement merely proved in Lean from those propositions
(see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal TopologyByExample

namespace TopologyByExample.Forcing

open SetTheory

/-! ### Bridging `TopologyByExample.OmegaOne` and `aleph1In Set.univ` -/

/-- Order isomorphism between `TopologyByExample.OmegaOne = (ω₁).ToType` and the elements of
`aleph1In Set.univ`. -/
def spaceOmegaOneIso :
    TopologyByExample.OmegaOne ≃o {x : ZFSet.{0} // x ∈ aleph1In (Set.univ : Set ZFSet.{0})} :=
  aleph1InUnivOrderIso

theorem spaceOmegaOneIso_mem_iff {a b : TopologyByExample.OmegaOne} :
    (spaceOmegaOneIso a : ZFSet.{0}) ∈ (spaceOmegaOneIso b : ZFSet.{0}) ↔ a < b :=
  aleph1InUnivOrderIso_mem_iff

theorem exists_spaceOmegaOneIso_eq {α : ZFSet.{0}}
    (hα : α ∈ aleph1In (Set.univ : Set ZFSet.{0})) :
    ∃ a : TopologyByExample.OmegaOne, (spaceOmegaOneIso a : ZFSet.{0}) = α :=
  ⟨spaceOmegaOneIso.symm ⟨α, hα⟩, by simp⟩

/-- Order isomorphism identifying `TopologyByExample.OmegaOne` with `OrdinalCombinatorics.OmegaOne`,
both of which are order isomorphic to `aleph1In Set.univ`. -/
def spaceOmegaOneEquivComb :
    TopologyByExample.OmegaOne ≃o OrdinalCombinatorics.OmegaOne :=
  spaceOmegaOneIso.trans (toZFSetOrderIsoOfEq aleph1In_univ_eq_omegaOneOrd).symm

theorem toZFSetOrderIso_spaceOmegaOneEquivComb (a : TopologyByExample.OmegaOne) :
    (toZFSetOrderIso omegaOneOrd (spaceOmegaOneEquivComb a) : ZFSet.{0}) =
      (spaceOmegaOneIso a : ZFSet.{0}) := by
  have h := (toZFSetOrderIsoOfEq aleph1In_univ_eq_omegaOneOrd).apply_symm_apply (spaceOmegaOneIso a)
  simpa only [spaceOmegaOneEquivComb, OrderIso.trans_apply, coe_toZFSetOrderIsoOfEq] using
    congrArg Subtype.val h

/-- Transfer a club subset of `TopologyByExample.OmegaOne` to `ZFSet.{0}`. -/
def codeSpaceClub (C : Set TopologyByExample.OmegaOne) : ZFSet.{0} :=
  (setEquivSubset omegaOneOrd (spaceOmegaOneEquivComb '' C) : ZFSet.{0})

theorem codeSpaceClub_subset_aleph1In (C : Set TopologyByExample.OmegaOne) :
    codeSpaceClub C ⊆ aleph1In (Set.univ : Set ZFSet.{0}) := by
  rw [aleph1In_univ_eq_omegaOneOrd]
  exact (setEquivSubset omegaOneOrd (spaceOmegaOneEquivComb '' C)).property

@[simp]
theorem spaceOmegaOneIso_mem_codeSpaceClub_iff {C : Set TopologyByExample.OmegaOne}
    {a : TopologyByExample.OmegaOne} :
    (spaceOmegaOneIso a : ZFSet.{0}) ∈ codeSpaceClub C ↔ a ∈ C := by
  rw [← toZFSetOrderIso_spaceOmegaOneEquivComb, codeSpaceClub,
    toZFSetOrderIso_mem_setEquivSubset_iff]
  exact ⟨fun ⟨b, hb, hba⟩ => spaceOmegaOneEquivComb.injective hba ▸ hb,
    fun ha => ⟨a, ha, rfl⟩⟩

theorem isClubIn_univ_codeSpaceClub_iff {C : Set TopologyByExample.OmegaOne} :
    IsClubIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C) ↔ IsClub C := by
  rw [codeSpaceClub, isClubIn_univ_iff]
  constructor
  · intro ⟨hdir, hcof⟩
    refine ⟨fun S hSC hSne hSdir a ha => ?_, fun a => ?_⟩
    · have hmem : spaceOmegaOneEquivComb a ∈ spaceOmegaOneEquivComb '' C := by
        refine hdir (Set.image_mono hSC) (hSne.image _)
          (hSdir.mono_comp spaceOmegaOneEquivComb.monotone) ⟨?_, ?_⟩
        · rintro _ ⟨x, hx, rfl⟩
          exact spaceOmegaOneEquivComb.monotone (ha.1 hx)
        · intro y hy
          have hle : a ≤ spaceOmegaOneEquivComb.symm y := ha.2 fun x hx =>
            spaceOmegaOneEquivComb.le_symm_apply.mpr (hy ⟨x, hx, rfl⟩)
          exact spaceOmegaOneEquivComb.le_symm_apply.mp hle
      obtain ⟨c, hcC, hcEq⟩ := hmem
      exact (spaceOmegaOneEquivComb.injective hcEq) ▸ hcC
    · obtain ⟨b, ⟨c, hcC, rfl⟩, hab⟩ := hcof (spaceOmegaOneEquivComb a)
      exact ⟨c, hcC, spaceOmegaOneEquivComb.le_iff_le.mp hab⟩
  · intro ⟨hdir, hcof⟩
    refine ⟨fun S hSC hSne hSdir b hb => ?_, fun b => ?_⟩
    · let S' : Set TopologyByExample.OmegaOne := spaceOmegaOneEquivComb.symm '' S
      have hS'C : S' ⊆ C := by
        rintro _ ⟨y, hyS, rfl⟩
        obtain ⟨c, hcC, rfl⟩ := hSC hyS
        simpa using hcC
      have hmem : spaceOmegaOneEquivComb.symm b ∈ C := by
        refine hdir hS'C (hSne.image _)
          (hSdir.mono_comp spaceOmegaOneEquivComb.symm.monotone) ⟨?_, ?_⟩
        · rintro _ ⟨y, hy, rfl⟩
          exact spaceOmegaOneEquivComb.symm.monotone (hb.1 hy)
        · intro x hx
          have hle : b ≤ spaceOmegaOneEquivComb x := hb.2 fun y hy =>
            spaceOmegaOneEquivComb.symm_apply_le.mp (hx ⟨y, hy, rfl⟩)
          exact spaceOmegaOneEquivComb.symm_apply_le.mpr hle
      exact ⟨spaceOmegaOneEquivComb.symm b, hmem, spaceOmegaOneEquivComb.apply_symm_apply b⟩
    · obtain ⟨c, hcC, hbc⟩ := hcof (spaceOmegaOneEquivComb.symm b)
      exact ⟨spaceOmegaOneEquivComb c, ⟨c, hcC, rfl⟩,
        by simpa using spaceOmegaOneEquivComb.monotone hbc⟩

/-! ### Coding increasing `ω₁`-towers and NSV posets in `Set.univ` -/

/-- Code a Lean function `A : TopologyByExample.OmegaOne → Set ℕ` as a `ZFSet` function
`aleph1In Set.univ → 𝒫(ω)`. -/
def codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ) : ZFSet.{0} :=
  funGraph (aleph1In (Set.univ : Set ZFSet.{0})) fun x =>
    codeSetNat (A (spaceOmegaOneIso.symm x))

theorem isFunc_codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ) :
    ZFSet.IsFunc (aleph1In (Set.univ : Set ZFSet.{0}))
      (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega)
      (codeOmegaOneTower A) :=
  isFunc_funGraph fun _ => codeSetNat_mem_powerset_omega _

@[simp]
theorem apply_codeOmegaOneTower (A : TopologyByExample.OmegaOne → Set ℕ)
    (a : TopologyByExample.OmegaOne) :
    apply (codeOmegaOneTower A) (spaceOmegaOneIso a : ZFSet.{0}) = codeSetNat (A a) := by
  rw [codeOmegaOneTower, apply_funGraph _ (spaceOmegaOneIso a).property,
    OrderIso.symm_apply_apply]

theorem isIncOmega1TowerIn_codeOmegaOneTower_iff
    {A : TopologyByExample.OmegaOne → Set ℕ} :
    IsIncOmega1TowerIn (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) ↔
      OrdinalCombinatorics.IsIncreasingOmega1Tower A := by
  rw [IsIncOmega1TowerIn, OrdinalCombinatorics.IsIncreasingOmega1Tower,
    and_iff_right (isFunc_codeOmegaOneTower A)]
  refine and_congr ?_ ?_
  · constructor
    · intro h a
      have := h _ (spaceOmegaOneIso a).property
      rwa [apply_codeOmegaOneTower, isInfiniteSubOmega_codeSetNat_iff] at this
    · intro h α hα
      obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hα
      rw [apply_codeOmegaOneTower, isInfiniteSubOmega_codeSetNat_iff]
      exact h a
  · constructor
    · intro h a b hab
      obtain ⟨h1, h2⟩ := h _ (spaceOmegaOneIso a).property _ (spaceOmegaOneIso b).property
        (spaceOmegaOneIso_mem_iff.mpr hab)
      rw [apply_codeOmegaOneTower, apply_codeOmegaOneTower, almostSubset_codeSetNat_iff] at h1 h2
      exact ⟨h1, h2⟩
    · intro h α hα β hβ hαβ
      obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hα
      obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hβ
      obtain ⟨h1, h2⟩ := h a b (spaceOmegaOneIso_mem_iff.mp hαβ)
      rw [apply_codeOmegaOneTower, apply_codeOmegaOneTower, almostSubset_codeSetNat_iff,
        almostSubset_codeSetNat_iff]
      exact ⟨h1, h2⟩

/-- Code an element of `OrdinalCombinatorics.nsvTriples C` as a `ZFSet` triple `((ξ, α), k)`. -/
def codeNsvTriple {C : Set TopologyByExample.OmegaOne}
    (t : OrdinalCombinatorics.nsvTriples C) : ZFSet.{0} :=
  ZFSet.pair
    (ZFSet.pair (spaceOmegaOneIso t.val.1 : ZFSet.{0})
      (spaceOmegaOneIso t.val.2.1 : ZFSet.{0}))
    (zfNat.{0} t.val.2.2)

theorem codeNsvTriple_injective {C : Set TopologyByExample.OmegaOne} :
    Function.Injective (codeNsvTriple (C := C)) := by
  intro t₁ t₂ h
  obtain ⟨h12, hk⟩ := ZFSet.pair_inj.mp h
  obtain ⟨hξ, hα⟩ := ZFSet.pair_inj.mp h12
  refine Subtype.ext (Prod.ext ?_ (Prod.ext ?_ ?_))
  · exact spaceOmegaOneIso.injective (Subtype.ext hξ)
  · exact spaceOmegaOneIso.injective (Subtype.ext hα)
  · exact zfNat_injective hk

theorem codeNsvTriple_mem {C : Set TopologyByExample.OmegaOne}
    (t : OrdinalCombinatorics.nsvTriples C) :
    codeNsvTriple t ∈ nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C) := by
  refine mem_nsvTriplesIn.mpr ⟨_, (spaceOmegaOneIso t.val.1).property,
    _, (spaceOmegaOneIso t.val.2.1).property, zfNat.{0} t.val.2.2, zfNat_mem_omega _,
    rfl, spaceOmegaOneIso_mem_iff.mpr t.property.1, fun β hβ ⟨h1, h2⟩ => ?_⟩
  have hβA : β ∈ aleph1In (Set.univ : Set ZFSet.{0}) := codeSpaceClub_subset_aleph1In C hβ
  obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hβA
  have hbC : b ∈ C := spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hβ
  have hlt : t.val.1 < b := spaceOmegaOneIso_mem_iff.mp h1
  have hle : b ≤ t.val.2.1 := by
    rcases h2 with hlt2 | heq2
    · exact (spaceOmegaOneIso_mem_iff.mp hlt2).le
    · exact (spaceOmegaOneIso.injective (Subtype.ext heq2)).le
  exact t.property.2 b hbC ⟨hlt, hle⟩

theorem exists_codeNsvTriple_eq {C : Set TopologyByExample.OmegaOne} {x : ZFSet.{0}}
    (hx : x ∈ nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) :
    ∃ t : OrdinalCombinatorics.nsvTriples C, codeNsvTriple t = x := by
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩ := mem_nsvTriplesIn.mp hx
  obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hξ
  obtain ⟨b, rfl⟩ := exists_spaceOmegaOneIso_eq hα
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨⟨(a, b, n), spaceOmegaOneIso_mem_iff.mp hξα, fun c hc ⟨hac, hcb⟩ => ?_⟩, rfl⟩
  refine hDisj _ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hc)
    ⟨spaceOmegaOneIso_mem_iff.mpr hac, ?_⟩
  rcases lt_or_eq_of_le hcb with hlt | rfl
  · exact Or.inl (spaceOmegaOneIso_mem_iff.mpr hlt)
  · exact Or.inr rfl

/-- Code a finite set of Lean NSV triples as a `ZFSet`. -/
def codeNsvFinset {C : Set TopologyByExample.OmegaOne}
    (F : Finset (OrdinalCombinatorics.nsvTriples C)) : ZFSet.{0} :=
  ZFSet.range fun t : F => codeNsvTriple t.val

theorem mem_codeNsvFinset_iff {C : Set TopologyByExample.OmegaOne}
    {F : Finset (OrdinalCombinatorics.nsvTriples C)} {x : ZFSet.{0}} :
    x ∈ codeNsvFinset F ↔ ∃ t ∈ F, codeNsvTriple t = x := by
  rw [codeNsvFinset, ZFSet.mem_range]
  exact ⟨fun ⟨⟨t, ht⟩, h⟩ => ⟨t, ht, h⟩, fun ⟨t, ht, h⟩ => ⟨⟨t, ht⟩, h⟩⟩

theorem codeNsvFinset_mem_nsvFinSubsetsIn {C : Set TopologyByExample.OmegaOne}
    (F : Finset (OrdinalCombinatorics.nsvTriples C)) :
    codeNsvFinset F ∈
      nsvFinSubsetsIn (Set.univ : Set ZFSet.{0})
        (nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) := by
  refine (mem_nsvFinSubsetsIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, fun x hx => ?_, ?_⟩
  · obtain ⟨t, -, rfl⟩ := mem_codeNsvFinset_iff.mp hx
    exact codeNsvTriple_mem t
  · rw [isFiniteIn_univ_iff]
    have hcoe : (codeNsvFinset F : Set ZFSet.{0}) =
        codeNsvTriple '' (F : Set (OrdinalCombinatorics.nsvTriples C)) := by
      ext x
      simp only [SetLike.mem_coe, mem_codeNsvFinset_iff, Set.mem_image]
    rw [hcoe]
    exact F.finite_toSet.image codeNsvTriple

theorem codeNsvFinset_subset_iff {C : Set TopologyByExample.OmegaOne}
    {F G : Finset (OrdinalCombinatorics.nsvTriples C)} :
    codeNsvFinset F ⊆ codeNsvFinset G ↔ F ⊆ G := by
  constructor
  · intro h t ht
    obtain ⟨t', ht', heq⟩ := mem_codeNsvFinset_iff.mp (h (mem_codeNsvFinset_iff.mpr ⟨t, ht, rfl⟩))
    exact codeNsvTriple_injective heq ▸ ht'
  · intro h x hx
    obtain ⟨t, ht, rfl⟩ := mem_codeNsvFinset_iff.mp hx
    exact mem_codeNsvFinset_iff.mpr ⟨t, h ht, rfl⟩

theorem codeNsvBasicSet_eq (A : TopologyByExample.OmegaOne → Set ℕ)
    (a b : TopologyByExample.OmegaOne) (k : ℕ) :
    nsvBasicSet (codeOmegaOneTower A) (spaceOmegaOneIso a : ZFSet.{0})
        (spaceOmegaOneIso b : ZFSet.{0}) (zfNat.{0} k) =
      codeSetNat (OrdinalCombinatorics.nsvBasicSet A a b k) := by
  ext x
  rw [nsvBasicSet_mem_iff, apply_codeOmegaOneTower, apply_codeOmegaOneTower]
  constructor
  · rintro ⟨hb, ha, hk⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hb)
    rw [zfNat_mem_codeSetNat_iff] at hb ha ⊢
    refine ⟨⟨hb, ha⟩, ?_⟩
    rw [Finset.mem_coe, Finset.mem_range]
    intro hlt
    exact hk (zfNat_mem_iff.mpr hlt)
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hx)
    rw [zfNat_mem_codeSetNat_iff] at hx
    refine ⟨zfNat_mem_codeSetNat_iff.mpr hx.1.1,
      fun h => hx.1.2 (zfNat_mem_codeSetNat_iff.mp h),
      fun h => hx.2 (Finset.mem_coe.mpr (Finset.mem_range.mpr (zfNat_mem_iff.mp h)))⟩

/-- In the universe `Set.univ`, `HasCCC Set.univ poset` agrees with
`SetTheory.CCC poset.Conditions`. -/
theorem hasCCC_univ_iff_ccc_conditions {poset : ForcingPoset (Set.univ : Set ZFSet.{0})} :
    HasCCC (Set.univ : Set ZFSet.{0}) poset ↔ CCC poset.Conditions := by
  constructor
  · intro h A hA
    exact ForcingPoset.countable_of_hasCCC_univ h A fun a ha b hb hne hc =>
      hA a ha b hb hne hc
  · intro h A _ hA
    let A' : Set poset.Conditions := {a | a.val ∈ A}
    have hA' : A'.Countable := by
      refine h A' fun a ha b hb hne ⟨r, har, hbr⟩ => ?_
      exact hA.2 a.val ha b.val hb (fun he => hne (Subtype.ext he)) ⟨r.val, r.property, har, hbr⟩
    have hcoe : (A : Set ZFSet.{0}) = Subtype.val '' A' := by
      ext x
      constructor
      · intro hx
        exact ⟨⟨x, hA.1 hx⟩, hx, rfl⟩
      · rintro ⟨a, ha, rfl⟩
        exact ha
    rw [isCountableIn_univ_iff]
    have h1 : #(A : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card A) :=
      ZFSet.cardinalMk_coe_sort
    have h2 : #(A : Set ZFSet.{0}) ≤ Cardinal.lift.{1, 0} ℵ₀ := by
      rw [hcoe, Cardinal.lift_aleph0]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hA'.image Subtype.val)
    rw [h1] at h2
    exact Cardinal.lift_le.mp h2

/-- Order isomorphism between the Lean NSV poset `OrdinalCombinatorics.nsvPoset A C` and the
conditions preorder of the forcing-library NSV poset `nsvPoset Set.univ (codeOmegaOneTower A)
(codeSpaceClub C)`. -/
def nsvPosetOrderIso (A : TopologyByExample.OmegaOne → Set ℕ)
    (C : Set TopologyByExample.OmegaOne) :
    OrdinalCombinatorics.nsvPoset A C ≃o
      (nsvPoset (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) (codeSpaceClub C)
        (Set.mem_univ _) (Set.mem_univ _)).Conditions := by
  classical
  let poset := nsvPoset (Set.univ : Set ZFSet.{0}) (codeOmegaOneTower A) (codeSpaceClub C)
    (Set.mem_univ _) (Set.mem_univ _)
  have hDisjIff : ∀ (F₀ F₁ : Finset (OrdinalCombinatorics.nsvTriples C)),
      NSVDisjoint (codeOmegaOneTower A) (codeNsvFinset F₀) (codeNsvFinset F₁) ↔
        ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
          Disjoint (OrdinalCombinatorics.nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
            (OrdinalCombinatorics.nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
    intro F₀ F₁
    constructor
    · intro h t₀ ht₀ t₁ ht₁
      rw [Set.disjoint_left]
      intro n hn₀ hn₁
      have hz₀ : zfNat.{0} n ∈ nsvBasicSet (codeOmegaOneTower A)
          (spaceOmegaOneIso t₀.val.1 : ZFSet.{0}) (spaceOmegaOneIso t₀.val.2.1 : ZFSet.{0})
          (zfNat.{0} t₀.val.2.2) := by
        rw [codeNsvBasicSet_eq]
        exact zfNat_mem_codeSetNat_iff.mpr hn₀
      have hz₁ : zfNat.{0} n ∈ nsvBasicSet (codeOmegaOneTower A)
          (spaceOmegaOneIso t₁.val.1 : ZFSet.{0}) (spaceOmegaOneIso t₁.val.2.1 : ZFSet.{0})
          (zfNat.{0} t₁.val.2.2) := by
        rw [codeNsvBasicSet_eq]
        exact zfNat_mem_codeSetNat_iff.mpr hn₁
      exact h _ (mem_codeNsvFinset_iff.mpr ⟨t₀, ht₀, rfl⟩)
        _ (mem_codeNsvFinset_iff.mpr ⟨t₁, ht₁, rfl⟩)
        _ _ _ rfl _ _ _ rfl _ hz₀ hz₁
    · intro h x₀ hx₀ x₁ hx₁ ξ₀ α₀ k₀ hx₀Eq ξ₁ α₁ k₁ hx₁Eq z hz₀ hz₁
      obtain ⟨t₀, ht₀, rfl⟩ := mem_codeNsvFinset_iff.mp hx₀
      obtain ⟨t₁, ht₁, rfl⟩ := mem_codeNsvFinset_iff.mp hx₁
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp hx₀Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp hx₁Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
      rw [codeNsvBasicSet_eq] at hz₀ hz₁
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (codeSetNat_subset_omega _ hz₀)
      exact Set.disjoint_left.mp (h t₀ ht₀ t₁ ht₁)
        (zfNat_mem_codeSetNat_iff.mp hz₀) (zfNat_mem_codeSetNat_iff.mp hz₁)
  have hDecodeFin : ∀ (F : ZFSet.{0}),
      F ∈ nsvFinSubsetsIn (Set.univ : Set ZFSet.{0})
          (nsvTriplesIn (Set.univ : Set ZFSet.{0}) (codeSpaceClub C)) →
      ∃ G : Finset (OrdinalCombinatorics.nsvTriples C), codeNsvFinset G = F := by
    intro F hF
    obtain ⟨-, hFsub, hFfin⟩ := (mem_nsvFinSubsetsIn (Set.mem_univ _)).mp hF
    have hFin : (F : Set ZFSet.{0}).Finite := isFiniteIn_univ_iff.mp hFfin
    let S : Set (OrdinalCombinatorics.nsvTriples C) := {t | codeNsvTriple t ∈ F}
    have hSfin : S.Finite := hFin.preimage fun t₁ _ t₂ _ h => codeNsvTriple_injective h
    refine ⟨hSfin.toFinset, ?_⟩
    ext x
    rw [mem_codeNsvFinset_iff]
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact hSfin.mem_toFinset.mp ht
    · intro hx
      obtain ⟨t, rfl⟩ := exists_codeNsvTriple_eq (hFsub hx)
      exact ⟨t, hSfin.mem_toFinset.mpr hx, rfl⟩
  let toFun : OrdinalCombinatorics.nsvPoset A C → poset.Conditions := fun p =>
    ⟨ZFSet.pair (codeNsvFinset p.val.1) (codeNsvFinset p.val.2),
      (mem_nsvPoset_P (Set.mem_univ _) (Set.mem_univ _)).mpr
        ⟨_, codeNsvFinset_mem_nsvFinSubsetsIn p.val.1,
         _, codeNsvFinset_mem_nsvFinSubsetsIn p.val.2,
         rfl, (hDisjIff p.val.1 p.val.2).mpr p.property⟩⟩
  have hbij : Function.Bijective toFun := by
    constructor
    · intro p q hpq
      have hpq' : ZFSet.pair (codeNsvFinset p.val.1) (codeNsvFinset p.val.2) =
          ZFSet.pair (codeNsvFinset q.val.1) (codeNsvFinset q.val.2) := congrArg Subtype.val hpq
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpq'
      refine Subtype.ext (Prod.ext ?_ ?_)
      · exact Finset.Subset.antisymm (codeNsvFinset_subset_iff.mp (h1 ▸ fun _ h => h))
          (codeNsvFinset_subset_iff.mp (h1.symm ▸ fun _ h => h))
      · exact Finset.Subset.antisymm (codeNsvFinset_subset_iff.mp (h2 ▸ fun _ h => h))
          (codeNsvFinset_subset_iff.mp (h2.symm ▸ fun _ h => h))
    · intro y
      obtain ⟨F₀, hF₀, F₁, hF₁, hyEq, hDisj⟩ :=
        (mem_nsvPoset_P (Set.mem_univ _) (Set.mem_univ _)).mp y.property
      obtain ⟨G₀, rfl⟩ := hDecodeFin F₀ hF₀
      obtain ⟨G₁, rfl⟩ := hDecodeFin F₁ hF₁
      exact ⟨⟨(G₀, G₁), (hDisjIff G₀ G₁).mp hDisj⟩, Subtype.ext hyEq.symm⟩
  let e : OrdinalCombinatorics.nsvPoset A C ≃ poset.Conditions := Equiv.ofBijective toFun hbij
  exact
    { toEquiv := e
      map_rel_iff' := fun {p q} => by
        change poset.Le (toFun q).val (toFun p).val ↔ p.val.1 ⊆ q.val.1 ∧ p.val.2 ⊆ q.val.2
        rw [nsvPoset_le_iff (Set.mem_univ _) (Set.mem_univ _) (toFun q).property (toFun p).property,
          codeNsvFinset_subset_iff, codeNsvFinset_subset_iff] }

/-- `ExistsNSVTowerIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`TopologyByExample.OrdinalCombinatorics.ExistsNSVTower`. -/
theorem existsNSVTowerIn_univ_iff :
    ExistsNSVTowerIn (Set.univ : Set ZFSet.{0}) ↔ OrdinalCombinatorics.ExistsNSVTower := by
  constructor
  · rintro ⟨A, _, hAtow, hAccc⟩
    let A' : TopologyByExample.OmegaOne → Set ℕ :=
      fun a => decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0}))
    have hAeq : codeOmegaOneTower A' = A := by
      have hFun := isFunction_of_isFunc hAtow.1
      ext p
      constructor
      · intro hp
        obtain ⟨⟨α, hα⟩, rfl⟩ := ZFSet.mem_range.mp hp
        have hmem := pair_apply_mem hFun ((dom_eq_of_isFunc hAtow.1).symm ▸ hα)
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        have hval : codeSetNat (A' (spaceOmegaOneIso.symm ⟨α, hα⟩)) = apply A α := by
          dsimp only [A']
          rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub]
        simpa [hval] using hmem
      · intro hp
        obtain ⟨α, hα, y, -, rfl⟩ := ZFSet.mem_prod.mp (hAtow.1.1 hp)
        have hval : apply A α = y := apply_eq_of_mem hFun hp
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        refine pair_mem_funGraph.mpr ⟨hα, ?_⟩
        dsimp only [A']
        rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub, hval]
    refine ⟨A', isIncOmega1TowerIn_codeOmegaOneTower_iff.mp (hAeq ▸ hAtow), fun C hC => ?_⟩
    have hCCC := hasCCC_univ_iff_ccc_conditions.mp
      (hAccc (codeSpaceClub C) (Set.mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC))
    rw [← hAeq] at hCCC
    exact CCC.of_orderIso (nsvPosetOrderIso A' C) hCCC
  · rintro ⟨A, hAtow, hAccc⟩
    refine ⟨codeOmegaOneTower A, Set.mem_univ _,
      isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hAtow, fun C _ hC => ?_⟩
    have hCsub : C ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hC.1
    let C' : Set TopologyByExample.OmegaOne :=
      spaceOmegaOneEquivComb.symm '' ((setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩)
    have hCeq : codeSpaceClub C' = C := by
      have himg : spaceOmegaOneEquivComb '' C' = (setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩ := by
        ext b
        simp only [C', Set.mem_image]
        exact ⟨fun ⟨_, ⟨z, hz, rfl⟩, hzb⟩ => by
            have hzb' : z = b := by simpa using hzb
            exact hzb' ▸ hz,
          fun hb => ⟨spaceOmegaOneEquivComb.symm b, ⟨b, hb, rfl⟩, by simp⟩⟩
      rw [codeSpaceClub, himg]
      exact congrArg Subtype.val ((setEquivSubset omegaOneOrd).apply_symm_apply ⟨C, hCsub⟩)
    rw [← hCeq] at hC ⊢
    rw [hasCCC_univ_iff_ccc_conditions]
    exact CCC.of_orderIso (nsvPosetOrderIso A C').symm
      (hAccc C' (isClubIn_univ_codeSpaceClub_iff.mp hC))

theorem satisfies_existsNSVTowerSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsNSVTowerSentence ↔
      OrdinalCombinatorics.ExistsNSVTower :=
  satisfies_existsNSVTowerSentence.trans existsNSVTowerIn_univ_iff

/-! ### ZFC independence and Model 6 joint consistency -/

/-- The sentence `existsNSVTowerSentence`, which in `ZFSet.{0}` says
`OrdinalCombinatorics.ExistsNSVTower`, is independent of ZFC (witnessed by Model 6 and Model 8). -/
def existsNSVTowerIndependentOfZFC :
    IndependentOfZFC OrdinalCombinatorics.ExistsNSVTower where
  sentence := existsNSVTowerSentence
  isSentence := isSentence_existsNSVTowerSentence
  faithful := satisfies_existsNSVTowerSentence_univ_iff
  model := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
    exact ⟨M, satisfies_existsNSVTowerSentence.mpr hNSV⟩
  model_not := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hNotNSV⟩ :=
      exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩

/-- **Model 6 (`MA(ℵ₁) + NSV`)**: `MartinsAxiomKappa (Cardinal.aleph 1)` and
`OrdinalCombinatorics.ExistsNSVTower` hold simultaneously in a countable transitive model of ZFC. -/
def model6MAAndNSVConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ OrdinalCombinatorics.ExistsNSVTower) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    existsNSVTowerIndependentOfZFC.toConsistentWithZFC
    (by
      obtain ⟨M, hMA, -, -, -, -, -, -, -, -, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
      exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_existsNSVTowerSentence.mpr hNSV⟩)

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Axioms.Independence.OCA
section _Consolidated_004

/-!
# Todorčević's Open Coloring Axiom at `ℵ₁` (`OCA(ℵ₁)`): faithfulness and independence

The forcing library formalizes Todorčević's Open Coloring Axiom on subsets of Baire space `ω^ω` of
cardinality at most `ℵ₁` by the closed first-order sentence `ocaAleph1Sentence`, equivalent in
every transitive model `M` of ZFC to `OCAAleph1In M`
(`TopologyByExample.Forcing.Examples.OCAModel`).

This file introduces the matching Lean-level proposition `TopologyByExample.SetTheory.OCAAleph1`
(and proves that full `SetTheory.OCA` implies `SetTheory.OCAAleph1`), establishes faithfulness at
the ambient universe `Set.univ : Set ZFSet.{0}`, and packages its ZFC independence and Model 8
joint consistency:

* `SetTheory.OCAAleph1`: for every `X ⊆ (ℕ → ℕ)` of size `#X ≤ ℵ₁` and every symmetric open
  `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`, either `X` has an uncountable `K₀`-homogeneous subset or `X` is a
  countable union of `K₁`-homogeneous subsets.
* `SetTheory.ocaAleph1_of_oca`: `SetTheory.OCA → SetTheory.OCAAleph1`.
* `ocaAleph1In_univ_iff` and `satisfies_ocaAleph1Sentence_univ_iff`:
  `Satisfies Set.univ ocaAleph1Sentence ↔ SetTheory.OCAAleph1`.
* `ocaAleph1IndependentOfZFC`: `IndependentOfZFC SetTheory.OCAAleph1` (Model 8 vs Model 6).
* `model8ConsistentWithZFC`: Model 8 (`OCAAleph1 ∧ MA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ ¬ExistsNSVTower`).

What these bundles certify is the independence/consistency of `ocaAleph1Sentence`. Note that
`OCAAleph1` is restricted to subspaces of `ℕ → ℕ` of size `≤ ℵ₁`, which is strictly weaker than
full `SetTheory.OCA` on arbitrary separable metric spaces when `𝔠 > ℵ₁` unless additional lifting
is proved.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- **Todorčević's Open Coloring Axiom at `ℵ₁` (`OCA(ℵ₁)`)**: for every subset `X ⊆ (ℕ → ℕ)` of
Baire space of cardinality `#X ≤ ℵ₁` and every symmetric open subset `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`,
either `X` has an uncountable `K₀`-homogeneous subset, or `X` is covered by countably many
`K₁`-homogeneous subsets. -/
def OCAAleph1 : Prop :=
  ∀ (X : Set (ℕ → ℕ)), #X ≤ Cardinal.aleph 1 →
    ∀ (K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))),
      IsOpen K₀ → (∀ x y, (x, y) ∈ K₀ → (y, x) ∈ K₀) →
      (∃ H : Set (ℕ → ℕ), H ⊆ X ∧ ¬ H.Countable ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K₀) ∨
      (∃ C : ℕ → Set (ℕ → ℕ), X ⊆ ⋃ n, C n ∧
        ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K₀)

/-- Full `OCA` on arbitrary separable metric spaces implies `OCAAleph1` on subspaces of Baire space
`ℕ → ℕ`. -/
theorem ocaAleph1_of_oca (hOCA : OCA) : OCAAleph1 := by
  intro X _ K₀ hK₀open hK₀symm
  let : MetricSpace (ℕ → ℕ) := TopologicalSpace.metrizableSpaceMetric (ℕ → ℕ)
  let K₀' : Set (X × X) := (fun p : X × X => (p.1.val, p.2.val)) ⁻¹' K₀
  have hK₀'open : IsOpen K₀' :=
    hK₀open.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have hK₀'symm : ∀ x y : X, (x, y) ∈ K₀' → (y, x) ∈ K₀' := fun x y h => hK₀symm x.val y.val h
  rcases hOCA X K₀' hK₀'open hK₀'symm with ⟨H, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Subtype.val '' H, Subtype.coe_image_subset X H, ?_, ?_⟩
    · intro hcnt
      exact hHunc ((hcnt.preimage Subtype.val_injective).mono (Set.subset_preimage_image _ _))
    · rintro _ ⟨x, hxH, rfl⟩ _ ⟨y, hyH, rfl⟩ hne
      exact hHhom x hxH y hyH (fun h => hne (congrArg Subtype.val h))
  · right
    refine ⟨fun n => Subtype.val '' C n, ?_, ?_⟩
    · intro x hx
      have hxU : (⟨x, hx⟩ : X) ∈ ⋃ n, C n := by rw [hCcov]; trivial
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hxU
      exact Set.mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hxn, rfl⟩
    · rintro n _ ⟨x, hxC, rfl⟩ _ ⟨y, hyC, rfl⟩ hne
      exact hChom n x hxC y hyC (fun h => hne (congrArg Subtype.val h))

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open SetTheory

/-! ### Finite prefixes and cylinders in Baire space `ℕ → ℕ` -/

private theorem zfNat_lt_iff_mem {m n : ℕ} :
    zfNat.{0} m ∈ zfNat.{0} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

private theorem codeNatFunFamily_mem_iff {F : Set (ℕ → ℕ)} {x : ZFSet.{0}} :
    x ∈ codeNatFunFamily F ↔ ∃ f ∈ F, codeNatFun f = x := by
  rw [codeNatFunFamily, ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨f, hf, hEq⟩ => ⟨hEq ▸ codeNatFun_mem_omegaFunsIn f, f, hf, hEq⟩⟩

/-- Code the length-`n` prefix of `f : ℕ → ℕ` as a `ZFSet` finite sequence in `finSeqs ω`. -/
def codeNatPrefix (f : ℕ → ℕ) (n : ℕ) : ZFSet.{0} :=
  ZFSet.range fun i : Fin n => ZFSet.pair (zfNat.{0} i.val) (zfNat.{0} (f i.val))

theorem pair_mem_codeNatPrefix_iff {f : ℕ → ℕ} {n : ℕ} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ codeNatPrefix f n ↔
      ∃ i < n, x = zfNat.{0} i ∧ y = zfNat.{0} (f i) := by
  rw [codeNatPrefix, ZFSet.mem_range]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi.symm
    exact ⟨i.val, i.isLt, rfl, rfl⟩
  · rintro ⟨i, hi, rfl, rfl⟩
    exact ⟨⟨i, hi⟩, rfl⟩

theorem codeNatPrefix_mem_finSeqs (f : ℕ → ℕ) (n : ℕ) :
    codeNatPrefix f n ∈ finSeqs ZFSet.omega.{0} := by
  refine mem_finSeqs.mpr ⟨zfNat.{0} n, zfNat_mem_omega n, ⟨fun p hp => ?_, fun x hx => ?_⟩⟩
  · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_lt_iff_mem.mpr i.isLt, zfNat_mem_omega (f i.val)⟩
  · have hxW : x ∈ ZFSet.omega.{0} :=
      isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
    have hi : i < n := zfNat_lt_iff_mem.mp hx
    refine ⟨zfNat.{0} (f i), pair_mem_codeNatPrefix_iff.mpr ⟨i, hi, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨j, _, hij, rfl⟩ := pair_mem_codeNatPrefix_iff.mp hy
    rw [zfNat_injective hij]

theorem codeNatPrefix_subset_codeNatFun_iff {f g : ℕ → ℕ} {n : ℕ} :
    codeNatPrefix f n ⊆ codeNatFun g ↔ ∀ i < n, g i = f i := by
  constructor
  · intro hsub i hi
    have hp : ZFSet.pair (zfNat.{0} i) (zfNat.{0} (f i)) ∈ codeNatFun g :=
      hsub (pair_mem_codeNatPrefix_iff.mpr ⟨i, hi, rfl, rfl⟩)
    obtain ⟨m, him, hval⟩ := pair_mem_codeNatFun_iff.mp hp
    have hm : i = m := zfNat_injective him
    subst hm
    exact (zfNat_injective hval).symm
  · intro hagree p hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    rw [← hagree i.val i.isLt]
    exact pair_mem_codeNatFun_iff.mpr ⟨i.val, rfl, rfl⟩

/-- The cylinder in Baire space `ℕ → ℕ` determined by a finite sequence `s ∈ finSeqs ω`. -/
def baireCylinder (s : ZFSet.{0}) : Set (ℕ → ℕ) :=
  {f | s ⊆ codeNatFun f}

theorem isOpen_baireCylinder {s : ZFSet.{0}} (hs : s ∈ finSeqs ZFSet.omega.{0}) :
    IsOpen (baireCylinder s) := by
  obtain ⟨wn, hwn, hsFunc⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
  have hval : ∀ i : Fin n, ∃ k : ℕ, apply s (zfNat.{0} i.val) = zfNat.{0} k := fun i =>
    mem_omega_iff.mp (apply_mem_codomain hsFunc (zfNat_lt_iff_mem.mpr i.isLt))
  have hEq : baireCylinder s = ⋂ i : Fin n, {f : ℕ → ℕ | f i.val = (hval i).choose} := by
    ext f
    simp only [baireCylinder, Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · intro hsub i
      have hpair : ZFSet.pair (zfNat.{0} i.val) (apply s (zfNat.{0} i.val)) ∈ s :=
        pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ (zfNat_lt_iff_mem.mpr i.isLt))
      have hin := hsub hpair
      rw [(hval i).choose_spec] at hin
      obtain ⟨m, him, hfk⟩ := pair_mem_codeNatFun_iff.mp hin
      have hm : i.val = m := zfNat_injective him
      rw [← hm] at hfk
      exact (zfNat_injective hfk).symm
    · intro hcoord p hp
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
      have hxW : x ∈ ZFSet.omega.{0} :=
        isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
      have hi : i < n := zfNat_lt_iff_mem.mp hx
      have hyEq : apply s (zfNat.{0} i) = y := apply_eq_of_mem (isFunction_of_isFunc hsFunc) hp
      rw [← hyEq, (hval ⟨i, hi⟩).choose_spec, ← hcoord ⟨i, hi⟩]
      exact pair_mem_codeNatFun_iff.mpr ⟨i, rfl, rfl⟩
  rw [hEq]
  refine isOpen_iInter_of_finite fun i => ?_
  exact show IsOpen ((fun f : ℕ → ℕ => f i.val) ⁻¹' {(hval i).choose}) from
    (isOpen_discrete ({(hval i).choose} : Set ℕ)).preimage (continuous_apply i.val)

theorem exists_prefix_prod_subset_of_isOpen {K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))}
    (hK₀ : IsOpen K₀) {f g : ℕ → ℕ} (hfg : (f, g) ∈ K₀) :
    ∃ n : ℕ, baireCylinder (codeNatPrefix f n) ×ˢ baireCylinder (codeNatPrefix g n) ⊆ K₀ := by
  have hnhds : K₀ ∈ nhds (f, g) := hK₀.mem_nhds hfg
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hnhds
  obtain ⟨U, hU, V, hV, hUV⟩ := hnhds
  rw [nhds_pi, Filter.mem_pi] at hU hV
  obtain ⟨I, hIfin, sU, hsU, hIU⟩ := hU
  obtain ⟨J, hJfin, sV, hsV, hJV⟩ := hV
  let S : Finset ℕ := hIfin.toFinset ∪ hJfin.toFinset
  let n : ℕ := S.sup id + 1
  refine ⟨n, fun ⟨f', g'⟩ ⟨hf', hg'⟩ => hUV ⟨hIU ?_, hJV ?_⟩⟩
  · intro i hiI
    have hiS : i ∈ S := Finset.mem_union_left _ (hIfin.mem_toFinset.mpr hiI)
    have hin : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiS)
    have heq : f' i = f i := (codeNatPrefix_subset_codeNatFun_iff.mp hf') i hin
    dsimp only
    rw [heq]
    exact mem_of_mem_nhds (hsU i)
  · intro j hjJ
    have hjS : j ∈ S := Finset.mem_union_right _ (hJfin.mem_toFinset.mpr hjJ)
    have hjn : j < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hjS)
    have heq : g' j = g j := (codeNatPrefix_subset_codeNatFun_iff.mp hg') j hjn
    dsimp only
    rw [heq]
    exact mem_of_mem_nhds (hsV j)

/-! ### Faithfulness and independence of `OCAAleph1` -/

/-- `OCAAleph1In` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.OCAAleph1`. -/
theorem ocaAleph1In_univ_iff :
    OCAAleph1In (Set.univ : Set ZFSet.{0}) ↔ OCAAleph1 := by
  constructor
  · intro hOCA X hXcard K₀ hK₀open hK₀symm
    let X_zf := codeNatFunFamily X
    have hXsub :
        X_zf ⊆ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0}) ZFSet.omega ZFSet.omega := by
      rw [oca_funsIn_omega_eq_omegaFunsIn]
      exact codeNatFunFamily_subset X
    have hXinj :
        HasInjectionIn (Set.univ : Set ZFSet.{0}) X_zf (aleph1In (Set.univ : Set ZFSet.{0})) := by
      rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
      have hcard : ZFSet.card X_zf = #X :=
        card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
      exact hcard.le.trans hXcard
    let B : ZFSet.{0} := ZFSet.sep
      (fun pr => ∃ s ∈ finSeqs ZFSet.omega.{0}, ∃ t ∈ finSeqs ZFSet.omega.{0},
        pr = ZFSet.pair s t ∧ baireCylinder s ×ˢ baireCylinder t ⊆ K₀)
      (ZFSet.prod (finSeqs ZFSet.omega.{0}) (finSeqs ZFSet.omega.{0}))
    have hBsymm : OCABasisSymm B := by
      intro s t hst
      obtain ⟨hprod, s', hs', t', ht', hEq, hsub⟩ := ZFSet.mem_sep.mp hst
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht', hs'⟩, t, ht', s, hs', rfl, ?_⟩
      rintro ⟨f, g⟩ ⟨hf, hg⟩
      exact hK₀symm g f (hsub ⟨hg, hf⟩)
    have hBiff : ∀ f g : ℕ → ℕ, OCAOpenPair B (codeNatFun f) (codeNatFun g) ↔ (f, g) ∈ K₀ := by
      intro f g
      constructor
      · rintro ⟨s, _, t, _, hst, hsf, htg⟩
        obtain ⟨_, s', _, t', _, hEq, hsub⟩ := ZFSet.mem_sep.mp hst
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hsub ⟨hsf, htg⟩
      · intro hfg
        obtain ⟨n, hsub⟩ := exists_prefix_prod_subset_of_isOpen hK₀open hfg
        refine ⟨codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
          codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, ?_,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl⟩
        exact ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨codeNatPrefix_mem_finSeqs f n, codeNatPrefix_mem_finSeqs g n⟩,
           codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
           codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, rfl, hsub⟩
    rcases hOCA X_zf (Set.mem_univ _) hXsub hXinj B (Set.mem_univ _) ZFSet.sep_subset hBsymm with
      ⟨H_zf, -, hHsub, hHunc, hHhom⟩ | ⟨C_zf, -, hCfunc, hCcov, hChom⟩
    · left
      let H : Set (ℕ → ℕ) := {f | codeNatFun f ∈ H_zf}
      have hHcard : ZFSet.card H_zf = #H := by
        refine card_eq_of_mem_iff_image codeNatFun_injective fun x => ?_
        constructor
        · intro hx
          obtain ⟨f, _, rfl⟩ := codeNatFunFamily_mem_iff.mp (hHsub hx)
          exact ⟨f, hx, rfl⟩
        · rintro ⟨f, hf, rfl⟩
          exact hf
      refine ⟨H, fun f hf => codeNatFun_mem_codeNatFunFamily_iff.mp (hHsub hf), ?_, ?_⟩
      · intro hcnt
        rw [isCountableIn_univ_iff, hHcard] at hHunc
        exact hHunc (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)
      · intro f hf g hg hne
        exact (hBiff f g).mp (hHhom _ hf _ hg (fun h => hne (codeNatFun_injective h)))
    · right
      let C : ℕ → Set (ℕ → ℕ) := fun n => {f | codeNatFun f ∈ apply C_zf (zfNat.{0} n)}
      refine ⟨C, fun f hf => ?_, fun n f hf g hg hne hfg => ?_⟩
      · obtain ⟨wn, hwn, hfC⟩ := hCcov (codeNatFun f) (codeNatFun_mem_codeNatFunFamily_iff.mpr hf)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        exact Set.mem_iUnion.mpr ⟨n, hfC⟩
      · exact hChom (zfNat.{0} n) (zfNat_mem_omega n) _ hf _ hg
          (fun h => hne (codeNatFun_injective h)) ((hBiff f g).mpr hfg)
  · intro hOCA X_zf _ hXsub hXinj B _ hBsub hBsymm
    rw [oca_funsIn_omega_eq_omegaFunsIn] at hXsub
    let X : Set (ℕ → ℕ) := {f | codeNatFun f ∈ X_zf}
    have hXeq : codeNatFunFamily X = X_zf := by
      ext x
      rw [codeNatFunFamily_mem_iff]
      constructor
      · rintro ⟨f, hf, rfl⟩
        exact hf
      · intro hx
        refine ⟨decodeNatFun x, ?_, codeNatFun_decodeNatFun (hXsub hx)⟩
        change codeNatFun (decodeNatFun x) ∈ X_zf
        rwa [codeNatFun_decodeNatFun (hXsub hx)]
    have hXcard : #X ≤ Cardinal.aleph 1 := by
      rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hXinj
      have hcard : ZFSet.card X_zf = #X := by
        rw [← hXeq]
        exact card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
      exact hcard ▸ hXinj
    let K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
      {p | OCAOpenPair B (codeNatFun p.1) (codeNatFun p.2)}
    have hK₀open : IsOpen K₀ := by
      have hEq : K₀ = ⋃ pr : {pr : ZFSet.{0} // pr ∈ B},
          ⋃ s : {s : ZFSet.{0} // s ∈ finSeqs ZFSet.omega.{0}},
          ⋃ t : {t : ZFSet.{0} // t ∈ finSeqs ZFSet.omega.{0}},
          ⋃ (_ : pr.val = ZFSet.pair s.val t.val),
            baireCylinder s.val ×ˢ baireCylinder t.val := by
        ext ⟨f, g⟩
        simp only [K₀, Set.mem_ofPred_eq, Set.mem_iUnion, OCAOpenPair, Set.mem_prod, baireCylinder]
        constructor
        · rintro ⟨s, hs, t, ht, hst, hsf, htg⟩
          exact ⟨⟨ZFSet.pair s t, hst⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
        · rintro ⟨⟨pr, hpr⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
          exact ⟨s, hs, t, ht, hpr, hsf, htg⟩
      rw [hEq]
      refine isOpen_iUnion fun _ => isOpen_iUnion fun s => isOpen_iUnion fun t =>
        isOpen_iUnion fun _ =>
          (isOpen_baireCylinder s.property).prod (isOpen_baireCylinder t.property)
    have hK₀symm : ∀ f g, (f, g) ∈ K₀ → (g, f) ∈ K₀ := fun f g h =>
      oca_openPair_symm hBsymm h
    rcases hOCA X hXcard K₀ hK₀open hK₀symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
    · left
      refine ⟨codeNatFunFamily H, Set.mem_univ _, ?_, ?_, ?_⟩
      · intro x hx
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        exact hHsub hfH
      · rw [isCountableIn_univ_iff]
        have hcard : ZFSet.card (codeNatFunFamily H) = #H :=
          card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
        rw [hcard, Cardinal.le_aleph0_iff_set_countable]
        exact hHunc
      · intro x hx y hy hne
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨g, hgH, rfl⟩ := codeNatFunFamily_mem_iff.mp hy
        exact hHhom f hfH g hgH (fun h => hne (congrArg codeNatFun h))
    · right
      let C_zf : ZFSet.{0} := funGraph ZFSet.omega.{0} fun wn =>
        codeNatFunFamily (C (mem_omega_iff.mp wn.property).choose ∩ X)
      have hCapp : ∀ n : ℕ, apply C_zf (zfNat.{0} n) = codeNatFunFamily (C n ∩ X) := fun n => by
        rw [apply_funGraph _ (zfNat_mem_omega n)]
        have hEq : (mem_omega_iff.mp (zfNat_mem_omega n)).choose = n :=
          zfNat_injective (mem_omega_iff.mp (zfNat_mem_omega n)).choose_spec.symm
        rw [hEq]
      refine ⟨C_zf, Set.mem_univ _,
        isFunc_funGraph fun wn => mem_powersetIn_univ.mpr fun x hx => ?_,
        fun x hx => ?_, fun wn hwn x hx y hy hne => ?_⟩
      · obtain ⟨f, ⟨_, hfX⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        exact hfX
      · rw [← hXeq] at hx
        obtain ⟨f, hfX, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨n, hfn⟩ := Set.mem_iUnion.mp (hCcov hfX)
        refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
        rw [hCapp n, codeNatFun_mem_codeNatFunFamily_iff]
        exact ⟨hfn, hfX⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        rw [hCapp n] at hx hy
        obtain ⟨f, ⟨hfC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨g, ⟨hgC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hy
        exact hChom n f hfC g hgC (fun h => hne (congrArg codeNatFun h))

/-- The sentence `ocaAleph1Sentence`, read in the universe `ZFSet.{0}`, says
`SetTheory.OCAAleph1`. -/
theorem satisfies_ocaAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) ocaAleph1Sentence ↔ OCAAleph1 :=
  satisfies_ocaAleph1Sentence.trans ocaAleph1In_univ_iff

/-- **ZFC independence of `OCA(ℵ₁)`**: `ocaAleph1Sentence`, which in `ZFSet.{0}` says
`SetTheory.OCAAleph1`, holds in Model 8 (`OCA(ℵ₁) + MA(ℵ₁)`) and fails in Model 6
(`MA(ℵ₁) + NSV`). -/
def ocaAleph1IndependentOfZFC : IndependentOfZFC OCAAleph1 where
  sentence := ocaAleph1Sentence
  isSentence := isSentence_ocaAleph1Sentence
  faithful := satisfies_ocaAleph1Sentence_univ_iff
  model := by
    obtain ⟨M, hOCA, _⟩ := exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, satisfies_ocaAleph1Sentence.mpr hOCA⟩
  model_not := by
    obtain ⟨M₆, hMA, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
    exact ⟨M₆, fun hSat =>
      ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
        (satisfies_ocaAleph1Sentence.mp hSat) hMA hNSV⟩

/-- **Model 8 (`OCA(ℵ₁) + MA(ℵ₁) + c = ℵ₂ + ¬NSV`)**: a single countable transitive model of ZFC
satisfies `OCAAleph1`, `MA(ℵ₁)`, `𝔠 = ℵ₂`, and `¬ ExistsNSVTower` simultaneously. -/
def model8ConsistentWithZFC :
    ConsistentWithZFC
      (OCAAleph1 ∧ MartinsAxiomKappa (Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2 ∧ ¬ OrdinalCombinatorics.ExistsNSVTower) :=
  ocaAleph1IndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
      (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
        existsNSVTowerIndependentOfZFC.neg.toConsistentWithZFC
        (by
          obtain ⟨M, _, _, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
            exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
          exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
            fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩))
      (by
        obtain ⟨M, _, hMA, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
          exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
        exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩))
    (by
      obtain ⟨M, hOCA, hMA, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
        exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
      exact ⟨M, satisfies_ocaAleph1Sentence.mpr hOCA,
        satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩)

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Axioms.Independence.OCAFull
section _Consolidated_005

/-!
# Todorčević's Open Coloring Axiom on subsets of Baire space

`SetTheory.OCABaire` is the Open Coloring Axiom for arbitrary subsets of Baire space `ℕ → ℕ`: it is
`SetTheory.OCAAleph1` without the restriction `#X ≤ ℵ₁`. This file proves faithfulness of the
first-order sentence `ocaSentence` (`TopologyByExample.Forcing.OCAIn`) at the ambient universe
`Set.univ : Set ZFSet.{0}`, exactly as for `OCAAleph1`.

## Main results

* `SetTheory.OCABaire`: the statement.
* `SetTheory.ocaBaire_of_oca`: `OCA → OCABaire`; `SetTheory.ocaAleph1_of_ocaBaire`.
* `ocaIn_univ_iff`: `OCAIn Set.univ ↔ OCABaire`.
* `satisfies_ocaSentence_univ_iff`: `Satisfies Set.univ ocaSentence ↔ OCABaire`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- **Todorčević's Open Coloring Axiom for subsets of Baire space**: for every `X ⊆ (ℕ → ℕ)` and
every symmetric open `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`, either `X` has an uncountable `K₀`-homogeneous
subset, or `X` is covered by countably many `K₁`-homogeneous subsets. -/
def OCABaire : Prop :=
  ∀ (X : Set (ℕ → ℕ)) (K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))),
    IsOpen K₀ → (∀ x y, (x, y) ∈ K₀ → (y, x) ∈ K₀) →
    (∃ H : Set (ℕ → ℕ), H ⊆ X ∧ ¬ H.Countable ∧
      ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K₀) ∨
    (∃ C : ℕ → Set (ℕ → ℕ), X ⊆ ⋃ n, C n ∧
      ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K₀)

/-- The axiom for all subsets of Baire space implies it for those of size `≤ ℵ₁`. -/
theorem ocaAleph1_of_ocaBaire (h : OCABaire) : OCAAleph1 :=
  fun X _ K₀ hK₀open hK₀symm => h X K₀ hK₀open hK₀symm

/-- Full `OCA` on separable metric spaces implies `OCABaire`. -/
theorem ocaBaire_of_oca (hOCA : OCA) : OCABaire := by
  intro X K₀ hK₀open hK₀symm
  let : MetricSpace (ℕ → ℕ) := TopologicalSpace.metrizableSpaceMetric (ℕ → ℕ)
  let K₀' : Set (X × X) := (fun p : X × X => (p.1.val, p.2.val)) ⁻¹' K₀
  have hK₀'open : IsOpen K₀' :=
    hK₀open.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have hK₀'symm : ∀ x y : X, (x, y) ∈ K₀' → (y, x) ∈ K₀' := fun x y h => hK₀symm x.val y.val h
  rcases hOCA X K₀' hK₀'open hK₀'symm with ⟨H, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Subtype.val '' H, Subtype.coe_image_subset X H, ?_, ?_⟩
    · intro hcnt
      exact hHunc ((hcnt.preimage Subtype.val_injective).mono (Set.subset_preimage_image _ _))
    · rintro _ ⟨x, hxH, rfl⟩ _ ⟨y, hyH, rfl⟩ hne
      exact hHhom x hxH y hyH (fun h => hne (congrArg Subtype.val h))
  · right
    refine ⟨fun n => Subtype.val '' C n, ?_, ?_⟩
    · intro x hx
      have hxU : (⟨x, hx⟩ : X) ∈ ⋃ n, C n := by rw [hCcov]; trivial
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hxU
      exact Set.mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hxn, rfl⟩
    · rintro n _ ⟨x, hxC, rfl⟩ _ ⟨y, hyC, rfl⟩ hne
      exact hChom n x hxC y hyC (fun h => hne (congrArg Subtype.val h))

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open SetTheory

private theorem codeNatFunFamily_mem_iff_m005 {F : Set (ℕ → ℕ)} {x : ZFSet.{0}} :
    x ∈ codeNatFunFamily F ↔ ∃ f ∈ F, codeNatFun f = x := by
  rw [codeNatFunFamily, ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨f, hf, hEq⟩ => ⟨hEq ▸ codeNatFun_mem_omegaFunsIn f, f, hf, hEq⟩⟩

/-- `OCAIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.OCABaire`. -/
theorem ocaIn_univ_iff :
    OCAIn (Set.univ : Set ZFSet.{0}) ↔ OCABaire := by
  constructor
  · intro hOCA X K₀ hK₀open hK₀symm
    let X_zf := codeNatFunFamily X
    have hXsub :
        X_zf ⊆ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0}) ZFSet.omega ZFSet.omega := by
      rw [oca_funsIn_omega_eq_omegaFunsIn]
      exact codeNatFunFamily_subset X
    let B : ZFSet.{0} := ZFSet.sep
      (fun pr => ∃ s ∈ finSeqs ZFSet.omega.{0}, ∃ t ∈ finSeqs ZFSet.omega.{0},
        pr = ZFSet.pair s t ∧ baireCylinder s ×ˢ baireCylinder t ⊆ K₀)
      (ZFSet.prod (finSeqs ZFSet.omega.{0}) (finSeqs ZFSet.omega.{0}))
    have hBsymm : OCABasisSymm B := by
      intro s t hst
      obtain ⟨hprod, s', hs', t', ht', hEq, hsub⟩ := ZFSet.mem_sep.mp hst
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht', hs'⟩, t, ht', s, hs', rfl, ?_⟩
      rintro ⟨f, g⟩ ⟨hf, hg⟩
      exact hK₀symm g f (hsub ⟨hg, hf⟩)
    have hBiff : ∀ f g : ℕ → ℕ, OCAOpenPair B (codeNatFun f) (codeNatFun g) ↔ (f, g) ∈ K₀ := by
      intro f g
      constructor
      · rintro ⟨s, _, t, _, hst, hsf, htg⟩
        obtain ⟨_, s', _, t', _, hEq, hsub⟩ := ZFSet.mem_sep.mp hst
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hsub ⟨hsf, htg⟩
      · intro hfg
        obtain ⟨n, hsub⟩ := exists_prefix_prod_subset_of_isOpen hK₀open hfg
        refine ⟨codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
          codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, ?_,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl⟩
        exact ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨codeNatPrefix_mem_finSeqs f n, codeNatPrefix_mem_finSeqs g n⟩,
           codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
           codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, rfl, hsub⟩
    rcases hOCA X_zf (Set.mem_univ _) hXsub B (Set.mem_univ _) ZFSet.sep_subset hBsymm with
      ⟨H_zf, -, hHsub, hHunc, hHhom⟩ | ⟨C_zf, -, hCfunc, hCcov, hChom⟩
    · left
      let H : Set (ℕ → ℕ) := {f | codeNatFun f ∈ H_zf}
      have hHcard : ZFSet.card H_zf = #H := by
        refine card_eq_of_mem_iff_image codeNatFun_injective fun x => ?_
        constructor
        · intro hx
          obtain ⟨f, _, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp (hHsub hx)
          exact ⟨f, hx, rfl⟩
        · rintro ⟨f, hf, rfl⟩
          exact hf
      refine ⟨H, fun f hf => codeNatFun_mem_codeNatFunFamily_iff.mp (hHsub hf), ?_, ?_⟩
      · intro hcnt
        rw [isCountableIn_univ_iff, hHcard] at hHunc
        exact hHunc (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)
      · intro f hf g hg hne
        exact (hBiff f g).mp (hHhom _ hf _ hg (fun h => hne (codeNatFun_injective h)))
    · right
      let C : ℕ → Set (ℕ → ℕ) := fun n => {f | codeNatFun f ∈ apply C_zf (zfNat.{0} n)}
      refine ⟨C, fun f hf => ?_, fun n f hf g hg hne hfg => ?_⟩
      · obtain ⟨wn, hwn, hfC⟩ := hCcov (codeNatFun f) (codeNatFun_mem_codeNatFunFamily_iff.mpr hf)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        exact Set.mem_iUnion.mpr ⟨n, hfC⟩
      · exact hChom (zfNat.{0} n) (zfNat_mem_omega n) _ hf _ hg
          (fun h => hne (codeNatFun_injective h)) ((hBiff f g).mpr hfg)
  · intro hOCA X_zf _ hXsub B _ hBsub hBsymm
    rw [oca_funsIn_omega_eq_omegaFunsIn] at hXsub
    let X : Set (ℕ → ℕ) := {f | codeNatFun f ∈ X_zf}
    have hXeq : codeNatFunFamily X = X_zf := by
      ext x
      rw [codeNatFunFamily_mem_iff_m005]
      constructor
      · rintro ⟨f, hf, rfl⟩
        exact hf
      · intro hx
        refine ⟨decodeNatFun x, ?_, codeNatFun_decodeNatFun (hXsub hx)⟩
        change codeNatFun (decodeNatFun x) ∈ X_zf
        rwa [codeNatFun_decodeNatFun (hXsub hx)]
    let K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
      {p | OCAOpenPair B (codeNatFun p.1) (codeNatFun p.2)}
    have hK₀open : IsOpen K₀ := by
      have hEq : K₀ = ⋃ pr : {pr : ZFSet.{0} // pr ∈ B},
          ⋃ s : {s : ZFSet.{0} // s ∈ finSeqs ZFSet.omega.{0}},
          ⋃ t : {t : ZFSet.{0} // t ∈ finSeqs ZFSet.omega.{0}},
          ⋃ (_ : pr.val = ZFSet.pair s.val t.val),
            baireCylinder s.val ×ˢ baireCylinder t.val := by
        ext ⟨f, g⟩
        simp only [K₀, Set.mem_ofPred_eq, Set.mem_iUnion, OCAOpenPair, Set.mem_prod, baireCylinder]
        constructor
        · rintro ⟨s, hs, t, ht, hst, hsf, htg⟩
          exact ⟨⟨ZFSet.pair s t, hst⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
        · rintro ⟨⟨pr, hpr⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
          exact ⟨s, hs, t, ht, hpr, hsf, htg⟩
      rw [hEq]
      refine isOpen_iUnion fun _ => isOpen_iUnion fun s => isOpen_iUnion fun t =>
        isOpen_iUnion fun _ =>
          (isOpen_baireCylinder s.property).prod (isOpen_baireCylinder t.property)
    have hK₀symm : ∀ f g, (f, g) ∈ K₀ → (g, f) ∈ K₀ := fun f g h =>
      oca_openPair_symm hBsymm h
    rcases hOCA X K₀ hK₀open hK₀symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
    · left
      refine ⟨codeNatFunFamily H, Set.mem_univ _, ?_, ?_, ?_⟩
      · intro x hx
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hx
        exact hHsub hfH
      · rw [isCountableIn_univ_iff]
        have hcard : ZFSet.card (codeNatFunFamily H) = #H :=
          card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff_m005
        rw [hcard, Cardinal.le_aleph0_iff_set_countable]
        exact hHunc
      · intro x hx y hy hne
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hx
        obtain ⟨g, hgH, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hy
        exact hHhom f hfH g hgH (fun h => hne (congrArg codeNatFun h))
    · right
      let C_zf : ZFSet.{0} := funGraph ZFSet.omega.{0} fun wn =>
        codeNatFunFamily (C (mem_omega_iff.mp wn.property).choose ∩ X)
      have hCapp : ∀ n : ℕ, apply C_zf (zfNat.{0} n) = codeNatFunFamily (C n ∩ X) := fun n => by
        rw [apply_funGraph _ (zfNat_mem_omega n)]
        have hEq : (mem_omega_iff.mp (zfNat_mem_omega n)).choose = n :=
          zfNat_injective (mem_omega_iff.mp (zfNat_mem_omega n)).choose_spec.symm
        rw [hEq]
      refine ⟨C_zf, Set.mem_univ _,
        isFunc_funGraph fun wn => mem_powersetIn_univ.mpr fun x hx => ?_,
        fun x hx => ?_, fun wn hwn x hx y hy hne => ?_⟩
      · obtain ⟨f, ⟨_, hfX⟩, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hx
        exact hfX
      · rw [← hXeq] at hx
        obtain ⟨f, hfX, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hx
        obtain ⟨n, hfn⟩ := Set.mem_iUnion.mp (hCcov hfX)
        refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
        rw [hCapp n, codeNatFun_mem_codeNatFunFamily_iff]
        exact ⟨hfn, hfX⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        rw [hCapp n] at hx hy
        obtain ⟨f, ⟨hfC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hx
        obtain ⟨g, ⟨hgC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff_m005.mp hy
        exact hChom n f hfC g hgC (fun h => hne (congrArg codeNatFun h))


/-- The sentence `ocaSentence`, read in the universe `ZFSet.{0}`, says `SetTheory.OCABaire`. -/
theorem satisfies_ocaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) ocaSentence ↔ OCABaire :=
  satisfies_ocaSentence.trans ocaIn_univ_iff

end TopologyByExample.Forcing

end

end _Consolidated_005

-- Source: TopologyByExample.Axioms.Independence.SigmaCentred
section _Consolidated_006

/-!
# `MA(σ-centred)` and `σ`-centred NSV towers: faithfulness and independence

This file bridges two `σ`-centred forcing axioms from the forcing library into
`TopologyByExample.Axioms.Independence`:

1. **`MA(σ-centred)`** (`martinAxiomSigmaCentredSentence` / `MartinAxiomSigmaCentredIn` ↔
   `SetTheory.MartinsAxiomSigmaCentredFull`):
   * `isSigmaCentredIn_univPosetOfPreorder`: a `σ`-centred Lean preorder with `⊥` yields a
     `σ`-centred forcing poset in `Set.univ`.
   * `isSigmaCentred_conditions_of_isSigmaCentredIn_univ`: a `σ`-centred forcing poset in
     `Set.univ` has `σ`-centred `Conditions`.
   * `martinAxiomSigmaCentredIn_univ_iff` and `satisfies_martinAxiomSigmaCentredSentence_univ_iff`.
   * `martinAxiomSigmaCentredIndependentOfZFC`: `IndependentOfZFC MartinsAxiomSigmaCentredFull`
     (Model 1 vs Model 2).

2. **`σ`-centred NSV towers (`NSV_σ`)** (`existsSigmaCentredNSVTowerSentence` /
   `ExistsSigmaCentredNSVTowerIn` ↔ `OrdinalCombinatorics.ExistsSigmaCentredNSVTower`):
   * `nsvIsSigmaCentredIn_univ_iff`: `nsvIsSigmaCentredIn Set.univ poset` agrees with
     `SetTheory.IsSigmaCentred poset.Conditions`.
   * `existsSigmaCentredNSVTowerIn_univ_iff` and
     `satisfies_existsSigmaCentredNSVTowerSentence_univ_iff` (reusing `nsvPosetOrderIso` from
     `NSVTower.lean`).
   * `existsSigmaCentredNSVTowerIndependentOfZFC`:
     `IndependentOfZFC ExistsSigmaCentredNSVTower` (Model 6b vs Model 8).

3. **Flagship joint-model consistency bundles**:
   * `model6bConsistentWithZFC`: Model 6b (`ExistsBinarySouslinTree ∧
     MartinsAxiomSigmaCentredFull ∧ ¬CH ∧ 𝔠 = ℵ₂ ∧ 2^{ℵ₁} = 𝔠 ∧ ExistsSigmaCentredNSVTower`).
   * `model7aConsistentWithZFC`: Model 7a (`ExistsBinarySouslinTree ∧
     MartinsAxiomSigmaCentredFull ∧ ¬CH ∧ 𝔠 = ℵ₂`).

What these bundles certify is the independence/consistency of the underlying set-theoretic
sentences. They do not certify the independence of statements merely proved in Lean from those
hypotheses (see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open SetTheory OrdinalCombinatorics SuslinLine

/-! ### Helper transfers for `IsSigmaCentred` -/

private theorem isSigmaCentred_of_orderIso {α β : Type*} [Preorder α] [Preorder β]
    (e : α ≃o β) (h : IsSigmaCentred α) : IsSigmaCentred β := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨(fun c => e '' c) '' C, hCcnt.image _, ?_, ?_⟩
  · rintro _ ⟨c, hcC, rfl⟩ F hF
    classical
    let F' : Finset α := F.image e.symm
    have hF' : (F' : Set α) ⊆ c := by
      intro a ha
      obtain ⟨b, hbF, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp ha)
      obtain ⟨a', ha'c, hba'⟩ := hF (Finset.mem_coe.mpr hbF)
      rw [← hba', e.symm_apply_apply]
      exact ha'c
    obtain ⟨p, hp⟩ := hCcent c hcC F' hF'
    refine ⟨e p, fun b hb => ?_⟩
    have hle := hp (e.symm b) (Finset.mem_image.mpr ⟨b, hb, rfl⟩)
    simpa using e.monotone hle
  · ext b
    simp only [Set.mem_sUnion, Set.mem_image, Set.mem_univ, iff_true]
    have hb : e.symm b ∈ ⋃₀ C := by rw [hCcov]; trivial
    obtain ⟨c, hcC, hmem⟩ := Set.mem_sUnion.mp hb
    exact ⟨e '' c, ⟨c, hcC, rfl⟩, e.symm b, hmem, e.apply_symm_apply b⟩

private theorem isSigmaCentred_withBot {P : Type*} [Preorder P] (h : IsSigmaCentred P) :
    IsSigmaCentred (WithBot P) := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨insert {(⊥ : WithBot P)} ((fun c : Set P => ((↑) : P → WithBot P) '' c) '' C),
    (hCcnt.image _).insert _, ?_, ?_⟩
  · rintro s (rfl | ⟨c, hcC, rfl⟩) F hF
    · refine ⟨⊥, fun x hx => ?_⟩
      have hmem : x = ⊥ := hF (Finset.mem_coe.mpr hx)
      exact hmem ▸ le_rfl
    · classical
      let F' : Finset P := F.preimage ((↑) : P → WithBot P)
        (fun a _ b _ hab => WithBot.coe_injective hab)
      have hF' : (F' : Set P) ⊆ c := by
        intro a ha
        have haF : (a : WithBot P) ∈ F := Finset.mem_preimage.mp (Finset.mem_coe.mp ha)
        obtain ⟨a', ha'c, hEq⟩ := hF (Finset.mem_coe.mpr haF)
        exact WithBot.coe_injective hEq ▸ ha'c
      obtain ⟨p, hp⟩ := hCcent c hcC F' hF'
      refine ⟨(p : WithBot P), fun x hx => ?_⟩
      obtain ⟨a, hac, rfl⟩ := hF (Finset.mem_coe.mpr hx)
      exact WithBot.coe_le_coe.mpr (hp a (Finset.mem_preimage.mpr hx))
  · ext x
    simp only [Set.mem_sUnion, Set.mem_insert_iff, Set.mem_image, Set.mem_univ, iff_true]
    cases x with
    | bot => exact ⟨{⊥}, Or.inl rfl, rfl⟩
    | coe a =>
      have ha : a ∈ ⋃₀ C := by rw [hCcov]; trivial
      obtain ⟨c, hcC, hac⟩ := Set.mem_sUnion.mp ha
      exact ⟨((↑) : P → WithBot P) '' c, Or.inr ⟨c, hcC, rfl⟩, a, hac, rfl⟩

/-! ### Faithfulness of `IsSigmaCentredIn` and `MartinAxiomSigmaCentredIn` -/

/-- A `σ`-centred Lean preorder with a least element yields a `σ`-centred forcing poset in
`Set.univ`. -/
theorem isSigmaCentredIn_univPosetOfPreorder {P : Type} [Preorder P] [OrderBot P]
    (h : IsSigmaCentred P) :
    IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) := by
  obtain ⟨C, hCcnt, hCcent, hCcov⟩ := h
  refine ⟨codeFamily C, Set.mem_univ _, ?_, ?_, ?_⟩
  · rw [isCountableIn_univ_iff]
    exact (card_codeFamily_le C).trans (Cardinal.le_aleph0_iff_set_countable.mpr hCcnt)
  · intro X hX
    obtain ⟨c, hcC, rfl⟩ := mem_codeFamily.mp hX
    refine ⟨fun x hx => ?_, fun F _ hFc hFfin => ?_⟩
    · obtain ⟨a, _, rfl⟩ := mem_codeSet.mp hx
      exact preorderCode_mem_preorderConditions a
    · rw [isFiniteIn_univ_iff] at hFfin
      let S : Set P := {a | preorderCode a ∈ F}
      have hSfin : S.Finite := by
        refine Set.Finite.of_finite_image (f := preorderCode) ?_ preorderCode_injective.injOn
        refine hFfin.subset fun x hx => ?_
        obtain ⟨a, haS, rfl⟩ := hx
        exact haS
      have hSsub : (hSfin.toFinset : Set P) ⊆ c := by
        intro a ha
        have haF : preorderCode a ∈ F := hSfin.mem_toFinset.mp (Finset.mem_coe.mp ha)
        exact preorderCode_mem_codeSet_iff.mp (hFc haF)
      obtain ⟨p, hp⟩ := hCcent c hcC hSfin.toFinset hSsub
      refine ⟨preorderCode p, preorderCode_mem_preorderConditions p, fun x hx => ?_⟩
      obtain ⟨a, _, rfl⟩ := mem_codeSet.mp (hFc hx)
      exact univPosetOfPreorder_le_iff.mpr (hp a (hSfin.mem_toFinset.mpr hx))
  · intro x hx
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hx
    have ha : a ∈ ⋃₀ C := by rw [hCcov]; trivial
    obtain ⟨c, hcC, hac⟩ := Set.mem_sUnion.mp ha
    exact ⟨codeSet c, mem_codeFamily.mpr ⟨c, hcC, rfl⟩, preorderCode_mem_codeSet_iff.mpr hac⟩

/-- If `poset` is `σ`-centred in `Set.univ`, then `poset.Conditions` is `σ`-centred as a Lean
preorder. -/
theorem isSigmaCentred_conditions_of_isSigmaCentredIn_univ
    {poset : ForcingPoset (Set.univ : Set ZFSet.{0})}
    (h : IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) poset) :
    IsSigmaCentred poset.Conditions := by
  obtain ⟨𝒞, -, h𝒞cnt, h𝒞cent, h𝒞cov⟩ := h
  rw [isCountableIn_univ_iff] at h𝒞cnt
  have h𝒞SetCnt : (𝒞 : Set ZFSet.{0}).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    have h1 : #((𝒞 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒞) :=
      ZFSet.cardinalMk_coe_sort
    rw [h1, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_le]
    exact h𝒞cnt
  let piece (C : ZFSet.{0}) : Set poset.Conditions := {p | p.val ∈ C}
  refine ⟨piece '' (𝒞 : Set ZFSet.{0}), h𝒞SetCnt.image piece, ?_, ?_⟩
  · rintro _ ⟨C, hC𝒞, rfl⟩ F hF
    let F_zf : ZFSet.{0} := ZFSet.range fun x : F => x.val.val
    have hF_sub : F_zf ⊆ C := by
      intro x hx
      obtain ⟨⟨p, hpF⟩, rfl⟩ := ZFSet.mem_range.mp hx
      exact hF (Finset.mem_coe.mpr hpF)
    have hF_fin : IsFiniteIn (Set.univ : Set ZFSet.{0}) F_zf := by
      rw [isFiniteIn_univ_iff]
      have hcoe : (F_zf : Set ZFSet.{0}) = (fun p : poset.Conditions => p.val) '' (F : Set _) := by
        ext x
        simp only [SetLike.mem_coe, F_zf, ZFSet.mem_range, Set.mem_image]
        exact ⟨fun ⟨⟨p, hp⟩, hpx⟩ => ⟨p, hp, hpx⟩, fun ⟨p, hp, hpx⟩ => ⟨⟨p, hp⟩, hpx⟩⟩
      rw [hcoe]
      exact F.finite_toSet.image _
    obtain ⟨q, hqP, hqLe⟩ := (h𝒞cent C hC𝒞).2 F_zf (Set.mem_univ _) hF_sub hF_fin
    refine ⟨⟨q, hqP⟩, fun p hpF => hqLe p.val (ZFSet.mem_range.mpr ⟨⟨p, hpF⟩, rfl⟩)⟩
  · ext p
    simp only [Set.mem_sUnion, Set.mem_image, Set.mem_univ, iff_true]
    obtain ⟨C, hC𝒞, hpC⟩ := h𝒞cov p.val p.property
    exact ⟨piece C, ⟨C, hC𝒞, rfl⟩, hpC⟩

/-- `MartinAxiomSigmaCentredIn` evaluated in `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.MartinsAxiomSigmaCentredFull`. -/
theorem martinAxiomSigmaCentredIn_univ_iff :
    MartinAxiomSigmaCentredIn (Set.univ : Set ZFSet.{0}) ↔ MartinsAxiomSigmaCentredFull := by
  constructor
  · intro hMA κ hκ
    rw [martinsAxiomSigmaCentred_iff_cofinal]
    intro P _ hPne hPsc D hD hDκ
    obtain ⟨p₀⟩ := hPne
    by_cases hDempty : D = ∅
    · refine ⟨{q | q ≤ p₀}, ⟨⟨p₀, le_rfl⟩, fun a ha b hb => ⟨p₀, le_rfl, ha, hb⟩,
        fun a b hba ha => hba.trans ha⟩, fun d hd => (hDempty ▸ hd).elim⟩
    · let D' : Set (Set (WithBot P)) := (fun d : Set P => ((↑) : P → WithBot P) '' d) '' D
      have hD'cof : ∀ d' ∈ D', IsCofinal d' := by
        rintro _ ⟨d, hdD, rfl⟩ x
        cases x with
        | bot =>
          obtain ⟨q, hqd, _⟩ := hD d hdD p₀
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, bot_le⟩
        | coe a =>
          obtain ⟨q, hqd, haq⟩ := hD d hdD a
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, WithBot.coe_le_coe.mpr haq⟩
      have hD'lt : #D' < Cardinal.continuum.{0} :=
        (Cardinal.mk_image_le.trans hDκ).trans_lt hκ
      have hSC : IsSigmaCentredIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder (WithBot P)) :=
        isSigmaCentredIn_univPosetOfPreorder (isSigmaCentred_withBot hPsc)
      have hNoInj : ¬ HasInjectionIn (Set.univ : Set ZFSet.{0})
          (TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) (codeFamily D') := by
        rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, not_le]
        exact (card_codeFamily_le D').trans_lt hD'lt
      have hDense : ∀ X ∈ codeFamily D', (univPosetOfPreorder (WithBot P)).IsDense X := by
        intro X hX
        obtain ⟨d', hd', rfl⟩ := mem_codeFamily.mp hX
        exact isDense_codeSet (hD'cof d' hd')
      obtain ⟨H, -, hHP, _, hup, hdir, hmeet⟩ :=
        hMA (univPosetOfPreorder (WithBot P)) hSC (codeFamily D') (Set.mem_univ _) hNoInj hDense
      let G : Set P := {a | preorderCode (a : WithBot P) ∈ H}
      refine ⟨G, ⟨?_, ?_, ?_⟩, fun d hdD => ?_⟩
      · obtain ⟨d₀, hd₀D⟩ := Set.ne_empty_iff_nonempty.mp hDempty
        obtain ⟨x, hxH, hxd₀⟩ :=
          hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d₀, hd₀D, rfl⟩, rfl⟩)
        obtain ⟨y, ⟨a, _, rfl⟩, rfl⟩ := mem_codeSet.mp hxd₀
        exact ⟨a, hxH⟩
      · intro a ha b hb
        obtain ⟨r, hrH, hra, hrb⟩ :=
          hdir (preorderCode (a : WithBot P)) ha (preorderCode (b : WithBot P)) hb
        obtain ⟨z, rfl⟩ := mem_preorderConditions.mp (hHP hrH)
        cases z with
        | bot =>
          have hbot := univPosetOfPreorder_le_iff.mp hra
          exact (WithBot.not_coe_le_bot a hbot).elim
        | coe c =>
          exact ⟨c, hrH, WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hra),
            WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hrb)⟩
      · intro a b hba ha
        exact hup _ ha _ (preorderCode_mem_preorderConditions (b : WithBot P))
          (univPosetOfPreorder_le_iff.mpr (WithBot.coe_le_coe.mpr hba))
      · obtain ⟨x, hxH, hxd⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d, hdD, rfl⟩, rfl⟩)
        obtain ⟨_, ⟨a, had, rfl⟩, rfl⟩ := mem_codeSet.mp hxd
        exact ⟨a, hxH, had⟩
  · intro hMA poset hSC 𝒟 _ hNoInj hDense
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, not_le] at hNoInj
    have hPsc : IsSigmaCentred poset.Conditions :=
      isSigmaCentred_conditions_of_isSigmaCentredIn_univ hSC
    let e : poset.Conditions ≃ Shrink.{0} poset.Conditions := equivShrink poset.Conditions
    let : Preorder (Shrink.{0} poset.Conditions) := Preorder.lift e.symm
    let eIso : poset.Conditions ≃o Shrink.{0} poset.Conditions :=
      { toEquiv := e
        map_rel_iff' := by
          intro a b
          change e.symm (e a) ≤ e.symm (e b) ↔ a ≤ b
          rw [e.symm_apply_apply, e.symm_apply_apply] }
    let mkC (x : ZFSet.{0}) (hx : x ∈ poset.P) : poset.Conditions := ⟨x, hx⟩
    have : Nonempty (Shrink.{0} poset.Conditions) := ⟨e (mkC poset.one poset.one_mem_P)⟩
    have hShrinkSC : IsSigmaCentred (Shrink.{0} poset.Conditions) :=
      isSigmaCentred_of_orderIso eIso hPsc
    let toSet (X : ZFSet.{0}) : Set (Shrink.{0} poset.Conditions) :=
      {x | (e.symm x).val ∈ X}
    let D : Set (Set (Shrink.{0} poset.Conditions)) := toSet '' (𝒟 : Set ZFSet.{0})
    have hD_cof : ∀ d ∈ D, IsCofinal d := by
      rintro _ ⟨X, hX𝒟, rfl⟩ x
      obtain ⟨q, hqX, hqLe⟩ := hDense X hX𝒟 (e.symm x).val (e.symm x).property
      refine ⟨e (mkC q hqLe.mem_left), ?_, ?_⟩
      · change (e.symm (e (mkC q hqLe.mem_left))).val ∈ X
        rw [e.symm_apply_apply]
        exact hqX
      · change e.symm x ≤ e.symm (e (mkC q hqLe.mem_left))
        rw [e.symm_apply_apply]
        exact hqLe
    have hD_card : #D ≤ ZFSet.card 𝒟 := by
      have hle : Cardinal.lift.{1, 0} #D ≤ #((𝒟 : Set ZFSet.{0})) := by
        simpa [D] using Cardinal.mk_image_le_lift (f := toSet) (s := (𝒟 : Set ZFSet.{0}))
      have hcard : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
        ZFSet.cardinalMk_coe_sort
      exact Cardinal.lift_le.mp (hle.trans_eq hcard)
    have hMAκ :=
      (martinsAxiomSigmaCentred_iff_cofinal (ZFSet.card 𝒟)).mp (hMA (ZFSet.card 𝒟) hNoInj)
    obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ := hMAκ (Shrink.{0} poset.Conditions) hShrinkSC D
      hD_cof hD_card
    have hone : e (mkC poset.one poset.one_mem_P) ∈ G := by
      have hle : e (mkC poset.one poset.one_mem_P) ≤ g := by
        change e.symm (e (mkC poset.one poset.one_mem_P)) ≤ e.symm g
        rw [e.symm_apply_apply]
        exact poset.le_one (e.symm g).val (e.symm g).property
      exact hlow hle hg
    refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, e (mkC x hx) ∈ G) poset.P,
      Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
    · intro p hp q hq hpq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      have hle : e (mkC q hq) ≤ e (mkC p hpP) := by
        change e.symm (e (mkC q hq)) ≤ e.symm (e (mkC p hpP))
        rw [e.symm_apply_apply, e.symm_apply_apply]
        exact hpq
      exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow hle hpG⟩
    · intro p hp q hq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
      refine ⟨(e.symm z).val, ZFSet.mem_sep.mpr ⟨(e.symm z).property, (e.symm z).property, ?_⟩,
        ?_, ?_⟩
      · have hmk : mkC (e.symm z).val (e.symm z).property = e.symm z := rfl
        rw [hmk, e.apply_symm_apply]
        exact hzG
      · have h1 : e.symm (e (mkC p hpP)) ≤ e.symm z := hpz
        rw [e.symm_apply_apply] at h1
        exact h1
      · have h2 : e.symm (e (mkC q hqP)) ≤ e.symm z := hqz
        rw [e.symm_apply_apply] at h2
        exact h2
    · intro X hX
      obtain ⟨x, hxG, hxX⟩ := hmeet (toSet X) ⟨X, hX, rfl⟩
      have hmk : mkC (e.symm x).val (e.symm x).property = e.symm x := rfl
      refine ⟨(e.symm x).val,
        ZFSet.mem_sep.mpr ⟨(e.symm x).property, (e.symm x).property, ?_⟩, hxX⟩
      rw [hmk, e.apply_symm_apply]
      exact hxG

/-- The sentence `martinAxiomSigmaCentredSentence`, read in the universe `ZFSet.{0}`, says
`SetTheory.MartinsAxiomSigmaCentredFull`. -/
theorem satisfies_martinAxiomSigmaCentredSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) martinAxiomSigmaCentredSentence ↔
      MartinsAxiomSigmaCentredFull :=
  satisfies_martinAxiomSigmaCentredSentence_iff.trans martinAxiomSigmaCentredIn_univ_iff

/-- **ZFC independence of `MA(σ-centred)`**: `martinAxiomSigmaCentredSentence`, which in `ZFSet.{0}`
says `SetTheory.MartinsAxiomSigmaCentredFull`, holds in Model 1 (and Model 7a) and fails in
Model 2. -/
def martinAxiomSigmaCentredIndependentOfZFC :
    IndependentOfZFC MartinsAxiomSigmaCentredFull where
  sentence := martinAxiomSigmaCentredSentence
  isSentence := isSentence_martinAxiomSigmaCentredSentence
  faithful := satisfies_martinAxiomSigmaCentredSentence_univ_iff
  model := let ⟨M, _, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩
  model_not := let ⟨M, _, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

/-! ### Faithfulness and independence of `ExistsSigmaCentredNSVTower` -/

/-- `nsvIsSigmaCentredIn Set.univ poset` agrees with `SetTheory.IsSigmaCentred poset.Conditions`. -/
theorem nsvIsSigmaCentredIn_univ_iff {poset : ForcingPoset (Set.univ : Set ZFSet.{0})} :
    nsvIsSigmaCentredIn (Set.univ : Set ZFSet.{0}) poset ↔ IsSigmaCentred poset.Conditions := by
  constructor
  · rintro ⟨f, -, hfFunc, hCent⟩
    let fiber (n : ℕ) : Set poset.Conditions :=
      {p | ZFSet.pair p.val (zfNat.{0} n) ∈ f}
    refine ⟨Set.range fiber, Set.countable_range fiber, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩ F hF
      let F_zf : ZFSet.{0} := ZFSet.range fun x : F => x.val.val
      have hF_mem : F_zf ∈ nsvFinSubsetsIn (Set.univ : Set ZFSet.{0}) poset.P := by
        refine (mem_nsvFinSubsetsIn (Set.mem_univ _)).mpr ⟨Set.mem_univ _, ?_, ?_⟩
        · intro x hx
          obtain ⟨⟨p, _⟩, rfl⟩ := ZFSet.mem_range.mp hx
          exact p.property
        · rw [isFiniteIn_univ_iff]
          have hcoe : (F_zf : Set ZFSet.{0}) =
              (fun p : poset.Conditions => p.val) '' (F : Set _) := by
            ext x
            simp only [SetLike.mem_coe, F_zf, ZFSet.mem_range, Set.mem_image]
            exact ⟨fun ⟨⟨p, hp⟩, hpx⟩ => ⟨p, hp, hpx⟩, fun ⟨p, hp, hpx⟩ => ⟨⟨p, hp⟩, hpx⟩⟩
          rw [hcoe]
          exact F.finite_toSet.image _
      have hF_fib : ∀ p ∈ F_zf, ZFSet.pair p (zfNat.{0} n) ∈ f := by
        intro x hx
        obtain ⟨⟨p, hpF⟩, rfl⟩ := ZFSet.mem_range.mp hx
        exact hF (Finset.mem_coe.mpr hpF)
      obtain ⟨r, hrP, hrLe⟩ := hCent (zfNat.{0} n) (zfNat_mem_omega n) F_zf hF_mem hF_fib
      exact ⟨⟨r, hrP⟩, fun p hpF => hrLe p.val (ZFSet.mem_range.mpr ⟨⟨p, hpF⟩, rfl⟩)⟩
    · ext p
      simp only [Set.mem_sUnion, Set.mem_range, Set.mem_univ, iff_true]
      obtain ⟨y, hpy, _⟩ := hfFunc.2 p.val p.property
      have hyW : y ∈ ZFSet.omega.{0} := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpy)).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hyW
      exact ⟨fiber n, ⟨n, rfl⟩, hpy⟩
  · intro hSC
    obtain ⟨C, hCcnt, hCcent, hCcov⟩ := hSC
    have hCne : C.Nonempty := by
      have h1 : (⟨poset.one, poset.one_mem_P⟩ : poset.Conditions) ∈ ⋃₀ C := by
        rw [hCcov]; trivial
      obtain ⟨c, hcC, _⟩ := Set.mem_sUnion.mp h1
      exact ⟨c, hcC⟩
    obtain ⟨enum, henum⟩ := hCcnt.exists_eq_range hCne
    have hex : ∀ p : {x : ZFSet.{0} // x ∈ poset.P},
        ∃ n : ℕ, (⟨p.val, p.property⟩ : poset.Conditions) ∈ enum n := fun p => by
      have hp : (⟨p.val, p.property⟩ : poset.Conditions) ∈ ⋃₀ C := by rw [hCcov]; trivial
      obtain ⟨c, hcC, hpc⟩ := Set.mem_sUnion.mp hp
      rw [henum] at hcC
      obtain ⟨n, rfl⟩ := hcC
      exact ⟨n, hpc⟩
    let pick (p : {x : ZFSet.{0} // x ∈ poset.P}) : ℕ := (hex p).choose
    have hpick : ∀ (p : {x : ZFSet.{0} // x ∈ poset.P}),
        (⟨p.val, p.property⟩ : poset.Conditions) ∈ enum (pick p) := fun p => (hex p).choose_spec
    let f : ZFSet.{0} := funGraph poset.P fun p => zfNat.{0} (pick p)
    refine ⟨f, Set.mem_univ _, isFunc_funGraph fun p => zfNat_mem_omega (pick p),
      fun wn hwn F hFmem hFfib => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
    obtain ⟨-, hFsub, hFfin⟩ := (mem_nsvFinSubsetsIn (Set.mem_univ _)).mp hFmem
    rw [isFiniteIn_univ_iff] at hFfin
    let S : Set poset.Conditions := {p | p.val ∈ F}
    have hSfin : S.Finite := by
      refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
      refine hFfin.subset fun x hx => ?_
      obtain ⟨p, hpS, rfl⟩ := hx
      exact hpS
    have hSsub : (hSfin.toFinset : Set poset.Conditions) ⊆ enum n := by
      intro p hp
      have hpF : p.val ∈ F := hSfin.mem_toFinset.mp (Finset.mem_coe.mp hp)
      have hpair := hFfib p.val hpF
      obtain ⟨hpP, heq⟩ := pair_mem_funGraph.mp hpair
      have hneq : pick ⟨p.val, hpP⟩ = n := zfNat_injective heq
      rw [← hneq]
      exact hpick ⟨p.val, hpP⟩
    have henumC : enum n ∈ C := henum ▸ Set.mem_range_self n
    obtain ⟨r, hr⟩ := hCcent (enum n) henumC hSfin.toFinset hSsub
    refine ⟨r.val, r.property, fun x hxF => ?_⟩
    exact hr ⟨x, hFsub hxF⟩ (hSfin.mem_toFinset.mpr hxF)

/-- `ExistsSigmaCentredNSVTowerIn` evaluated in `Set.univ : Set ZFSet.{0}` agrees with
`OrdinalCombinatorics.ExistsSigmaCentredNSVTower`. -/
theorem existsSigmaCentredNSVTowerIn_univ_iff :
    ExistsSigmaCentredNSVTowerIn (Set.univ : Set ZFSet.{0}) ↔ ExistsSigmaCentredNSVTower := by
  constructor
  · rintro ⟨A, hAM, hAtow, hAsc⟩
    let A' : TopologyByExample.OmegaOne → Set ℕ := fun a =>
      decodeSetNat (apply A (spaceOmegaOneIso a : ZFSet.{0}))
    have hAeq : codeOmegaOneTower A' = A := by
      have hFun := isFunction_of_isFunc hAtow.1
      ext p
      constructor
      · intro hp
        obtain ⟨⟨α, hα⟩, rfl⟩ := ZFSet.mem_range.mp hp
        have hmem := pair_apply_mem hFun ((dom_eq_of_isFunc hAtow.1).symm ▸ hα)
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        have hval : codeSetNat (A' (spaceOmegaOneIso.symm ⟨α, hα⟩)) = apply A α := by
          dsimp only [A']
          rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub]
        simpa [hval] using hmem
      · intro hp
        obtain ⟨α, hα, y, -, rfl⟩ := ZFSet.mem_prod.mp (hAtow.1.1 hp)
        have hval : apply A α = y := apply_eq_of_mem hFun hp
        have hsub : apply A α ⊆ ZFSet.omega := (hAtow.2.1 α hα).1
        refine pair_mem_funGraph.mpr ⟨hα, ?_⟩
        dsimp only [A']
        rw [OrderIso.apply_symm_apply, codeSetNat_decodeSetNat hsub, hval]
    refine ⟨A', isIncOmega1TowerIn_codeOmegaOneTower_iff.mp (hAeq ▸ hAtow), fun C hC => ?_⟩
    have hSC := nsvIsSigmaCentredIn_univ_iff.mp
      (hAsc (codeSpaceClub C) (Set.mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hC))
    rw [← hAeq] at hSC
    exact isSigmaCentred_of_orderIso (nsvPosetOrderIso A' C).symm hSC
  · rintro ⟨A, hAtow, hAsc⟩
    refine ⟨codeOmegaOneTower A, Set.mem_univ _,
      isIncOmega1TowerIn_codeOmegaOneTower_iff.mpr hAtow, fun C _ hC => ?_⟩
    have hCsub : C ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hC.1
    let C' : Set TopologyByExample.OmegaOne :=
      spaceOmegaOneEquivComb.symm '' ((setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩)
    have hCeq : codeSpaceClub C' = C := by
      have himg : spaceOmegaOneEquivComb '' C' = (setEquivSubset omegaOneOrd).symm ⟨C, hCsub⟩ := by
        ext b
        simp only [C', Set.mem_image]
        exact ⟨fun ⟨_, ⟨z, hz, rfl⟩, hzb⟩ => by
            have hzb' : z = b := by simpa using hzb
            exact hzb' ▸ hz,
          fun hb => ⟨spaceOmegaOneEquivComb.symm b, ⟨b, hb, rfl⟩, by simp⟩⟩
      rw [codeSpaceClub, himg]
      exact congrArg Subtype.val ((setEquivSubset omegaOneOrd).apply_symm_apply ⟨C, hCsub⟩)
    rw [← hCeq] at hC ⊢
    rw [nsvIsSigmaCentredIn_univ_iff]
    exact isSigmaCentred_of_orderIso (nsvPosetOrderIso A C')
      (hAsc C' (isClubIn_univ_codeSpaceClub_iff.mp hC))

/-- The sentence `existsSigmaCentredNSVTowerSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.ExistsSigmaCentredNSVTower`. -/
theorem satisfies_existsSigmaCentredNSVTowerSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsSigmaCentredNSVTowerSentence ↔
      ExistsSigmaCentredNSVTower :=
  satisfies_existsSigmaCentredNSVTowerSentence.trans existsSigmaCentredNSVTowerIn_univ_iff

/-- **ZFC independence of `ExistsSigmaCentredNSVTower`**: `existsSigmaCentredNSVTowerSentence`,
which in `ZFSet.{0}` says `OrdinalCombinatorics.ExistsSigmaCentredNSVTower`, holds in Model 6b and
fails in Model 8. -/
def existsSigmaCentredNSVTowerIndependentOfZFC :
    IndependentOfZFC ExistsSigmaCentredNSVTower where
  sentence := existsSigmaCentredNSVTowerSentence
  isSentence := isSentence_existsSigmaCentredNSVTowerSentence
  faithful := satisfies_existsSigmaCentredNSVTowerSentence_univ_iff
  model := by
    obtain ⟨M, -, -, -, -, -, hNSVSC⟩ := exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
    exact ⟨M, satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩
  model_not := by
    obtain ⟨M, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, hNotNSV⟩ :=
      exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, fun h => hNotNSV (existsSigmaCentredNSVTowerIn_implies_existsNSVTowerIn
      (satisfies_existsSigmaCentredNSVTowerSentence.mp h))⟩

/-! ### Flagship joint-model consistency bundles (Models 6b and 7a) -/

/-- **Model 6b (`ST + MA(σ-c.) + ¬CH + c = ℵ₂ + 2^{ℵ₁} = c + NSV_σ`)**: a single countable
transitive model of ZFC satisfies all six axioms simultaneously. -/
def model6bConsistentWithZFC :
    ConsistentWithZFC
      (ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
        ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
        (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0} ∧
        ExistsSigmaCentredNSVTower) :=
  binarySouslinTreeIndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomSigmaCentredIndependentOfZFC.toConsistentWithZFC.and
      (chIndependentOfZFC.neg.toConsistentWithZFC.and
        (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
          (powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC.and
            existsSigmaCentredNSVTowerIndependentOfZFC.toConsistentWithZFC
            (by
              obtain ⟨M, _, _, _, _, hPow, hNSVSC⟩ :=
                exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
              exact ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
                satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
          (by
            obtain ⟨M, _, _, _, hC2, hPow, hNSVSC⟩ :=
              exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
            exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
              satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
              satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
        (by
          obtain ⟨M, _, _, hNotCH, hC2, hPow, hNSVSC⟩ :=
            exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
          exact ⟨M, fun h => hNotCH (satisfies_chSentence_iff.mp h),
            satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
            satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
            satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
      (by
        obtain ⟨M, _, hMASC, hNotCH, hC2, hPow, hNSVSC⟩ :=
          exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
        exact ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
          fun h => hNotCH (satisfies_chSentence_iff.mp h),
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
          satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩))
    (by
      obtain ⟨M, hST, hMASC, hNotCH, hC2, hPow, hNSVSC⟩ :=
        exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
      exact ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr hST,
        satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
        fun h => hNotCH (satisfies_chSentence_iff.mp h),
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow,
        satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩)

/-- **Model 7a (`ST + MA(σ-c.) + ¬CH + c = ℵ₂`)**: a countable transitive model of ZFC satisfies
`ExistsBinarySouslinTree`, `MartinsAxiomSigmaCentredFull`, `¬CH`, and `𝔠 = ℵ₂` together. -/
def model7aConsistentWithZFC :
    ConsistentWithZFC
      (ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
        ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2) :=
  binarySouslinTreeIndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomSigmaCentredIndependentOfZFC.toConsistentWithZFC.and
      (chIndependentOfZFC.neg.toConsistentWithZFC.and
        continuumEqAleph2IndependentOfZFC.toConsistentWithZFC
        (by
          obtain ⟨M, _, _, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
          exact ⟨M, fun h => hNotCH (satisfies_chSentence_iff.mp h),
            satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩))
      (by
        obtain ⟨M, _, hMASC, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
        exact ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
          fun h => hNotCH (satisfies_chSentence_iff.mp h),
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩))
    (by
      obtain ⟨M, hST, hMASC, hNotCH, hC2, _⟩ := exists_ctm_model7a_st_ma_sigma_centred.{0}
      exact ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr hST,
        satisfies_martinAxiomSigmaCentredSentence_iff.mpr hMASC,
        fun h => hNotCH (satisfies_chSentence_iff.mp h),
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2⟩)

end TopologyByExample.Forcing

end

end _Consolidated_006

-- Source: TopologyByExample.Axioms.OCAReduction
section _Consolidated_007

/-!
# Reducing the Open Coloring Axiom to subsets of Baire space

Todorčević's Open Coloring Axiom for separable metric spaces (`SetTheory.OCA`) follows from the
axiom for subsets of Baire space (`SetTheory.OCABaire`). A separable metric space `X` is second
countable; fix an enumeration `e : ℕ → Set X` of a countable base `b` and send `x` to the
characteristic sequence `Φ x n = [x ∈ e n]`. The map `Φ` is injective, and for an open symmetric
`K₀ ⊆ X × X` the set
`O = ⋃ {(f, g) | f n = 1 ∧ g m = 1 : e n ×ˢ e m ⊆ K₀}`
is open in Baire space squared and satisfies `(Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀`. Symmetrising `O`
gives an open symmetric colouring of `Φ[X]` whose homogeneous sets pull back to those of `X`.

## Main results

* `SetTheory.oca_of_ocaBaire`: `OCABaire → OCA`.
* `SetTheory.ocaBaire_iff_oca`: the two statements are equivalent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

/-- **Reduction of separable metric spaces to Baire space**: `OCABaire` implies `OCA`. -/
theorem oca_of_ocaBaire (h : OCABaire) : OCA := by
  intro X _ _ K₀ hK₀open hK₀symm
  rcases isEmpty_or_nonempty X with hX | hX
  · right
    exact ⟨fun _ => ∅, by ext x; exact hX.elim x, fun _ x => by simp⟩
  obtain ⟨b, hbc, -, hbase⟩ := TopologicalSpace.exists_countable_basis X
  have hbne : b.Nonempty := by
    obtain ⟨x⟩ := hX
    obtain ⟨U, hU, hxU, -⟩ := hbase.exists_subset_of_mem_open (Set.mem_univ x) isOpen_univ
    exact ⟨U, hU⟩
  obtain ⟨e, he⟩ := hbc.exists_eq_range hbne
  have hbase' : TopologicalSpace.IsTopologicalBasis (Set.range e) := he ▸ hbase
  classical
  let Φ : X → ℕ → ℕ := fun x n => if x ∈ e n then 1 else 0
  have hΦ1 : ∀ x n, Φ x n = 1 ↔ x ∈ e n := fun x n => by
    by_cases hx : x ∈ e n <;> simp [Φ, hx]
  have hΦinj : Function.Injective Φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hU, hxU, hUy⟩ : ∃ U ∈ Set.range e, x ∈ U ∧ U ⊆ ({y}ᶜ : Set X) :=
      hbase'.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hne)
        isOpen_compl_singleton
    obtain ⟨n, rfl⟩ := hU
    have h1 : y ∈ e n := by
      rw [← hΦ1, ← hxy, hΦ1]; exact hxU
    exact hUy h1 rfl
  let O : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    ⋃ (n : ℕ) (m : ℕ) (_ : e n ×ˢ e m ⊆ K₀), {p | p.1 n = 1} ∩ {p | p.2 m = 1}
  have hOopen : IsOpen O := by
    refine isOpen_iUnion fun n => isOpen_iUnion fun m => isOpen_iUnion fun _ => ?_
    refine IsOpen.inter ?_ ?_
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.1 n) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply n).comp continuous_fst)
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.2 m) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply m).comp continuous_snd)
  have hO : ∀ x y, (Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀ := by
    intro x y
    constructor
    · intro hxy
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq] at hxy
      obtain ⟨n, m, hsub, hx, hy⟩ := hxy
      exact hsub ⟨(hΦ1 x n).mp hx, (hΦ1 y m).mp hy⟩
    · intro hxy
      obtain ⟨s, ⟨u, hu, v, hv, rfl⟩, hxyS, hsK⟩ :=
        (hbase'.prod hbase').exists_subset_of_mem_open hxy hK₀open
      obtain ⟨n, rfl⟩ := hu
      obtain ⟨m, rfl⟩ := hv
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq]
      exact ⟨n, m, hsK, (hΦ1 x n).mpr hxyS.1, (hΦ1 y m).mpr hxyS.2⟩
  let K₀' : Set ((ℕ → ℕ) × (ℕ → ℕ)) := O ∩ Prod.swap ⁻¹' O
  have hK₀'open : IsOpen K₀' := hOopen.inter (hOopen.preimage continuous_swap)
  have hK₀'symm : ∀ f g, (f, g) ∈ K₀' → (g, f) ∈ K₀' := fun f g hfg => ⟨hfg.2, hfg.1⟩
  have hK : ∀ x y, (Φ x, Φ y) ∈ K₀' ↔ (x, y) ∈ K₀ := by
    intro x y
    refine ⟨fun hxy => (hO x y).mp hxy.1, fun hxy => ⟨(hO x y).mpr hxy, ?_⟩⟩
    exact (hO y x).mpr (hK₀symm x y hxy)
  rcases h (Set.range Φ) K₀' hK₀'open hK₀'symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Φ ⁻¹' H, fun hcnt => hHunc ?_, ?_⟩
    · refine (hcnt.image Φ).mono fun f hf => ?_
      obtain ⟨x, rfl⟩ := hHsub hf
      exact ⟨x, hf, rfl⟩
    · intro x hx y hy hne
      exact (hK x y).mp (hHhom _ hx _ hy fun h => hne (hΦinj h))
  · right
    refine ⟨fun n => Φ ⁻¹' C n, ?_, fun n x hx y hy hne hxy => ?_⟩
    · ext x
      simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_univ, iff_true]
      exact Set.mem_iUnion.mp (hCcov ⟨x, rfl⟩)
    · exact hChom n _ hx _ hy (fun h => hne (hΦinj h)) ((hK x y).mpr hxy)

/-- The Open Coloring Axiom for separable metric spaces is equivalent to its restriction to
subsets of Baire space. -/
theorem ocaBaire_iff_oca : OCABaire ↔ OCA :=
  ⟨oca_of_ocaBaire, ocaBaire_of_oca⟩

end TopologyByExample.SetTheory

end

end _Consolidated_007
