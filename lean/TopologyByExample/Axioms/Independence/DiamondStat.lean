/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Forcing.Constructible.DiamondStat
public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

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
