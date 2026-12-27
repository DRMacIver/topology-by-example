/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.Constructible.GCH

/-!
# The canonical well-order of `L` by one formula

One formula defines the canonical well-order in every transitive model of the axiom of
constructibility and in every limit level above `ω`. The file also extends functions on an ordinal
by zero, and shows that every set of the model lies in a limit level of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel (funsIn funsIn_mem mem_funsIn powersetIn powersetIn_mem mem_powersetIn)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Uniform first-order predicate expressing `x <_L y` inside any transitive model of `axL`. -/
def IsLOrderLt (T : Set ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega.{u} ∧
  ∃ C ∈ T, IsCodedFormulas T w C ∧
  ∃ D ∈ T, IsFormDepth w C D ∧
  ∃ O ∈ T, IsFormOrder w C D O ∧
  ∃ δ ∈ T, ZFSet.IsOrdinal δ ∧
  ∃ L ∈ T, IsLOrderSeq T w C O δ L ∧
    ∃ X Y, ZFSet.pair δ (ZFSet.pair X Y) ∈ L ∧ ZFSet.pair x y ∈ Y

/-- The canonical order of `L` is defined by a formula without parameters. -/
theorem pureFormula_isLOrderLt (x y : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsLOrderLt T (ρ x) (ρ y)) := by
  -- Inside `ex w (+1), ex C (+2), ex D (+3), ex O (+4), ex δ (+5), ex L (+6)`:
  -- `0=L, 1=δ, 2=O, 3=D, 4=C, 5=w, (x+6)=x, (y+6)=y`
  have hMemY : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ X Y, ZFSet.pair (ρ 1) (ZFSet.pair X Y) ∈ ρ 0 ∧ ZFSet.pair (ρ (x + 6)) (ρ (y + 6)) ∈ Y) :=
    (PureDelta0.bex_pair_mem 0
      ((PureDelta0.eq 1 3).and (PureDelta0.bex_pair 0
        (PureDelta0.pair_mem (x + 10) (y + 10) 0)))).of_iff fun ρ =>
      ⟨fun ⟨a, P, hP, ha, X, Y, hXY, hxy⟩ => by
        simp only [envCons_zero, envCons_succ] at ha hXY hxy
        rw [ha, hXY] at hP; exact ⟨X, Y, hP, hxy⟩,
       fun ⟨X, Y, hP, hxy⟩ => ⟨ρ 1, ZFSet.pair X Y, hP, rfl, X, Y, rfl, hxy⟩⟩
  refine (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pureFormula_isCodedFormulas 1 0).and
      (PureFormula.ex ((pureDelta0_isFormDepth 2 1 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFormOrder 3 2 1 0).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isOrdinal 0).toPureFormula.and
            (PureFormula.ex ((pureFormula_isLOrderSeq 5 4 2 1 0).and
              hMemY.toPureFormula)))))))))))).of_iff fun _ _ _ _ => ?_
  simp only [IsLOrderLt, envCons_zero, envCons_succ]

/-- In any limit stage `lStage γ` (`γ > ω`), `IsLOrderLt` coincides with `lOrder γ`. -/
theorem isLOrderLt_lStage_iff {γ : Ordinal.{u}} (hLim : Order.IsSuccLimit γ)
    (hOm : Ordinal.omega0.{u} < γ) {x y : ZFSet.{u}} :
    IsLOrderLt { z : ZFSet.{u} | z ∈ lStage γ } x y ↔ ZFSet.pair x y ∈ lOrder γ := by
  have hTrans : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage γ } :=
    fun _ _ ha hb => isTransitive_lStage γ _ ha hb
  have h0 : (∅ : ZFSet.{u}) ∈ lStage γ := by
    rw [← Ordinal.toZFSet_zero]
    exact toZFSet_mem_lStage_of_lt (lt_trans Ordinal.omega0_pos hOm)
  have hSat : SatisfiesAxLProp { z : ZFSet.{u} | z ∈ lStage γ } :=
    (satisfies_axL_iff hTrans h0).mp (satisfies_axL_lStage_limit hOm
      (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)))
  have hPair' : ∀ a ∈ lStage γ, ∀ b ∈ lStage γ, ({a, b} : ZFSet.{u}) ∈ lStage γ := fun a ha b hb =>
    let ⟨u, hu, hEq⟩ := hSat.1 a ha b hb; hEq ▸ hu
  have hUn' : ∀ a ∈ lStage γ, ZFSet.sUnion a ∈ lStage γ := fun a ha =>
    let ⟨u, hu, hEq⟩ := hSat.2.1 a ha; hEq ▸ hu
  constructor
  · rintro ⟨w, hw, rfl, C, _, hC, D, _, hD, O, _, hO, δ, hδ, hδOrd, L, _, hL, X, Y, hXY, hxy⟩
    have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hTrans hw hPair' hUn').mp hC
    subst hCEq
    have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hD
    subst hDEq
    have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hO
    subst hOEq
    rw [← hδOrd.toZFSet_rank_eq] at hL hXY
    have hLEq : L = lOrderSeq δ.rank := isLOrderSeq_eq hL
    subst hLEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)
    have hlt : δ.rank < γ := rank_lStage γ ▸ ZFSet.rank_lt_of_mem hδ
    exact (lOrder_end_extension hlt).1 _ hxy
  · intro hxy
    have hns : ∀ β, γ ≠ Order.succ β := fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
    rw [lOrder_limit (ne_of_gt (lt_trans Ordinal.omega0_pos hOm)) hns, ZFSet.mem_sUnion] at hxy
    obtain ⟨_, hmem, hxyδ⟩ := hxy
    obtain ⟨⟨δ', hδ'mem⟩, rfl⟩ := ZFSet.mem_range.mp hmem
    have hδ'Ord : ZFSet.IsOrdinal δ' := (ZFSet.isOrdinal_toZFSet γ).mem hδ'mem
    have hδlt : δ'.rank < γ := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hδ'Ord.toZFSet_rank_eq]; exact hδ'mem
    obtain ⟨_, _, w, hw, rfl, C, hC, hIsC, D, hD, hIsD, O, hO, hIsO,
      _, _, _, _, hSeqEx, _⟩ := hSat
    have hδL : δ'.rank.toZFSet ∈ lStage γ := toZFSet_mem_lStage_of_lt hδlt
    obtain ⟨L, hLL, hIsL⟩ := hSeqEx δ'.rank.toZFSet hδL (ZFSet.isOrdinal_toZFSet δ'.rank)
    have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hTrans hw hPair' hUn').mp hIsC
    subst hCEq
    have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hIsD
    subst hDEq
    have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hIsO
    subst hOEq
    have hLEq : L = lOrderSeq δ'.rank := isLOrderSeq_eq hIsL
    exact ⟨ZFSet.omega, hw, rfl, codedFormulas, hC, hIsC, formDepth, hD, hIsD, formOrder, hO, hIsO,
      δ'.rank.toZFSet, hδL, ZFSet.isOrdinal_toZFSet δ'.rank, L, hLL, hIsL,
      lStage δ'.rank, lOrder δ'.rank, hLEq ▸ (pair_mem_lOrderSeq le_rfl).mpr rfl, hxyδ⟩

/-- Zero extension of a function `h : α → α` to `κ → κ` (putting `∅` on `κ \ α`). -/
def zeroExt (κ α h : ZFSet.{u}) : ZFSet.{u} :=
  h ∪ ZFSet.sep (fun p => ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅) (ZFSet.prod κ κ)

/-- Constant-zero function `α → α` (`∅` when `α = ∅`). -/
def constZero (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ ξ ∈ α, p = ZFSet.pair ξ ∅) (ZFSet.prod α α)

/-- The constant function with value zero is a function from `α` to `α`. -/
theorem isFunc_constZero {α : ZFSet.{u}} (hαOrd : ZFSet.IsOrdinal α) :
    ZFSet.IsFunc α α (constZero α) := by
  refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun ξ hξ => ?_⟩
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
      Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
    rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord hαOrd with hlt | heq | hgt
    · exact hlt
    · exact (ZFSet.notMem_empty ξ (heq ▸ hξ)).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0α⟩, ξ, hξ, rfl⟩, fun y hy => ?_⟩
  obtain ⟨_, _, _, hp⟩ := ZFSet.mem_sep.mp hy
  exact (ZFSet.pair_inj.mp hp).2

/-- The extension of `h` by zero is a function on `κ` in the model which agrees with `h` on `α`, and
it is characterized by a bounded formula. -/
theorem zeroExt_props {κ α h : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hακ : α ∈ κ) (hhM : h ∈ M) (hhF : ZFSet.IsFunc α α h) :
    zeroExt κ α h ∈ funsIn M κ κ ∧
    (∀ β ∈ α, apply (zeroExt κ α h) β = apply h β) ∧
    (∀ f : ZFSet.{u}, f = zeroExt κ α h ↔
      ZFSet.IsFunc κ κ f ∧ (∀ p ∈ h, p ∈ f) ∧
      (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅)) := by
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have hαSub : α ⊆ κ := hκOrd.isTransitive _ hακ
  have hRestM : ZFSet.sep (fun p => ∃ ξ ∈ κ, ξ ∉ α ∧ p = ZFSet.pair ξ ∅) (ZFSet.prod κ κ) ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ξ ∉ ρ 2 ∧ ∃ z ∈ ρ 1, z = ∅ ∧ ρ 0 = ZFSet.pair ξ z) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).not.and
        (PureDelta0.bex 2 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [κ, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hκM hκM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨ξ, hξ, hξn, _, _, rfl, hp⟩ => ⟨ξ, hξ, hξn, hp⟩,
      fun ⟨ξ, hξ, hξn, hp⟩ => ⟨ξ, hξ, hξn, ∅, h0κ, rfl, hp⟩⟩
  have hExtM : zeroExt κ α h ∈ M := TransitiveModel.union_mem hhM hRestM
  have hExtF : ZFSet.IsFunc κ κ (zeroExt κ α h) := by
    refine ⟨fun p hp => ?_, fun ξ hξ => ?_⟩
    · rcases ZFSet.mem_union.mp hp with hph | hpr
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hph)
        exact ZFSet.pair_mem_prod.mpr ⟨hαSub hx, hαSub hy⟩
      · exact (ZFSet.mem_sep.mp hpr).1
    · by_cases hξα : ξ ∈ α
      · obtain ⟨y, hξy, huniq⟩ := hhF.2 ξ hξα
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hξy), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact huniq y' h1
        · obtain ⟨_, ξ', _, hξ'n, hp⟩ := ZFSet.mem_sep.mp h2
          exact (hξ'n ((ZFSet.pair_inj.mp hp).1 ▸ hξα)).elim
      · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0κ⟩, ξ, hξ, hξα, rfl⟩)), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact (hξα (ZFSet.pair_mem_prod.mp (hhF.1 h1)).1).elim
        · obtain ⟨_, _, _, _, hp⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp hp).2
  refine ⟨(mem_funsIn hκM hκM).mpr ⟨hExtM, hExtF⟩, fun β hβ => ?_, fun f => ⟨?_, ?_⟩⟩
  · have h1 := pair_apply_mem (isFunction_of_isFunc hhF) ((dom_eq_of_isFunc hhF).symm ▸ hβ)
    exact apply_eq_of_mem (isFunction_of_isFunc hExtF) (ZFSet.mem_union.mpr (Or.inl h1))
  · rintro rfl
    refine ⟨hExtF, fun p hp => ZFSet.mem_union.mpr (Or.inl hp), fun p hp => ?_⟩
    rcases ZFSet.mem_union.mp hp with h1 | h2
    · exact Or.inl h1
    · exact Or.inr (ZFSet.mem_sep.mp h2).2
  · rintro ⟨hfF, hhf, hpf⟩
    ext p; constructor
    · intro hp
      rcases hpf p hp with h1 | ⟨ξ, hξκ, hξn, rfl⟩
      · exact ZFSet.mem_union.mpr (Or.inl h1)
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, h0κ⟩, ξ, hξκ, hξn, rfl⟩))
    · intro hp
      rcases ZFSet.mem_union.mp hp with h1 | h2
      · exact hhf p h1
      · obtain ⟨_, ξ, hξκ, hξn, rfl⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨y, hξy, _⟩ := hfF.2 ξ hξκ
        rcases hpf _ hξy with h1 | ⟨ξ', _, _, hp'⟩
        · exact (hξn (ZFSet.pair_mem_prod.mp (hhF.1 h1)).1).elim
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'; exact hξy

/-- Helper: every element of `M` (when `M ⊨ axL`) lies in `lStage θ` for a limit ordinal
`θ > ω` with `θ.toZFSet ∈ M`. -/
theorem exists_limit_lStage_mem (hProp : SatisfiesAxLProp M) {a : ZFSet.{u}} (haM : a ∈ M) :
    ∃ θ : Ordinal.{u}, Order.IsSuccLimit θ ∧ Ordinal.omega0.{u} < θ ∧
      θ.toZFSet ∈ M ∧ lStage θ ∈ M ∧ lOrder θ ∈ M ∧ a ∈ lStage θ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨δ, hδM, haL⟩ := (condensation_class TransitiveModel.trans hProp).2.2.2.2.2 a |>.mp haM
  let z := ordAdd δ.toZFSet ZFSet.omega.{u}
  have hzM : z ∈ M := ordAdd_mem hδM hW
  have hzOrd : ZFSet.IsOrdinal z := isOrdinal_ordAdd (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
  have hκM : cardSuccIn M z ∈ M := cardSuccIn_mem hzM
  have hκCard : IsCardinalIn M (cardSuccIn M z) := isCardinalIn_cardSuccIn hzM
  have hzMem : z ∈ cardSuccIn M z := mem_cardSuccIn_of_isOrdinal hzM hzOrd
  have hδLe : δ.toZFSet ⊆ z := by
    have h1 := ordAdd_eq_toZFSet (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
    intro x hx
    have hxOrd := (ZFSet.isOrdinal_toZFSet δ).mem hx
    have hlt : x.rank < δ.toZFSet.rank + ZFSet.omega.{u}.rank := by
      have h2 : x.rank < δ.toZFSet.rank := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq,
          (ZFSet.isOrdinal_toZFSet δ).toZFSet_rank_eq]
        exact hx
      exact lt_of_lt_of_le h2 le_self_add
    rw [show z = (δ.toZFSet.rank + ZFSet.omega.{u}.rank).toZFSet from h1, ← hxOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hWLe : ZFSet.omega.{u} ⊆ z := by
    have h1 := ordAdd_eq_toZFSet (ZFSet.isOrdinal_toZFSet δ) isOrdinal_omega
    intro x hx
    have hxOrd := isOrdinal_omega.mem hx
    have hlt : x.rank < δ.toZFSet.rank + ZFSet.omega.{u}.rank := by
      have h2 : x.rank < ZFSet.omega.{u}.rank := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq,
          isOrdinal_omega.toZFSet_rank_eq]
        exact hx
      exact lt_of_lt_of_le h2 (le_add_of_nonneg_left zero_le)
    rw [show z = (δ.toZFSet.rank + ZFSet.omega.{u}.rank).toZFSet from h1, ← hxOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hWSub : ZFSet.omega.{u} ⊆ cardSuccIn M z := fun x hx =>
    hκCard.1.isTransitive _ hzMem (hWLe hx)
  have hLim : Order.IsSuccLimit (cardSuccIn M z).rank :=
    isSuccLimit_rank_of_isCardinalIn hκM hκCard hWSub
  have hOmLt : Ordinal.omega0.{u} < (cardSuccIn M z).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, omega0_toZFSet_eq_omega, hκCard.1.toZFSet_rank_eq]
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hzOrd with h1 | h2 | h3
    · exact hκCard.1.isTransitive _ hzMem h1
    · exact h2 ▸ hzMem
    · exact (ZFSet.mem_irrefl z (hWLe h3)).elim
  have hδLt : δ < (cardSuccIn M z).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hκCard.1.toZFSet_rank_eq]
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_toZFSet δ) hzOrd with h1 | h2 | h3
    · exact hκCard.1.isTransitive _ hzMem h1
    · exact h2 ▸ hzMem
    · exact (ZFSet.mem_irrefl z (hδLe h3)).elim
  have hθM : (cardSuccIn M z).rank.toZFSet ∈ M := hκCard.1.toZFSet_rank_eq.symm ▸ hκM
  have hProps :=
    (condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (cardSuccIn M z).rank hθM
  exact ⟨(cardSuccIn M z).rank, hLim, hOmLt, hθM, hProps.2.1, hProps.2.2,
    lStage_mono (le_of_lt hδLt) haL⟩

end TopologyByExample.Forcing
