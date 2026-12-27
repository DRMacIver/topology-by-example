/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# The size of the poset of binary trees

Under GCH there are at most `κ⁺` conditions. Every condition has an extension with one more
level.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- Under `GCHIn M`, `|funsIn M κ κ⁺| ≤ κ⁺` for every infinite cardinal `κ ∈ M`. -/
lemma hasInjectionIn_funsIn_cardSucc {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (TransitiveModel.funsIn M κ (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hκpReg : IsRegularCardinalIn M κp := (isRegularCardinalIn_cardSuccIn hκM hκCard hWκ).1
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hFunsM : TransitiveModel.funsIn M κ κp ∈ M := TransitiveModel.funsIn_mem hκM hκpM
  have hPowFunsM : TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp) ∈ M :=
    TransitiveModel.powersetIn_mem hFunsM
  -- Every `f : κ → κp` has bounded range in `κp` (by regularity of `κp`), so `f ∈ funsIn M κ γ`
  -- for some `γ ∈ κp`.
  let F := ZFSet.sep (fun z =>
      ∃ γ ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp),
        z = ZFSet.pair γ B ∧ ∀ f ∈ TransitiveModel.funsIn M κ κp, (f ∈ B ↔ ZFSet.IsFunc κ γ f))
    (ZFSet.prod κp (TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp)))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ γ ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp),
          z = ZFSet.pair γ B ∧ ∀ f ∈ TransitiveModel.funsIn M κ κp,
            (f ∈ B ↔ ZFSet.IsFunc κ γ f)) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPowFunsM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.ball_const hT hFunsM
              ((Delta0Pred.mem hNe 0 1).iff
                (((delta0Pred_isFunc_var).spec hκM).reindex
                  (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff
        (fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) |>.toDefinable
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκpM hPowFunsM)
  have hFFunc : ZFSet.IsFunc κp
      (TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp)) F := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    have hγM : γ ∈ M := hT hκpM hγ
    have hSubF : TransitiveModel.funsIn M κ γ ⊆ TransitiveModel.funsIn M κ κp := fun f hf => by
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hγM).mp hf
      refine (TransitiveModel.mem_funsIn hκM hκpM).mpr ⟨hfM, fun z hz => ?_, hfFunc.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hκpCard.1.isTransitive _ hγ hy⟩
    have hBIn : TransitiveModel.funsIn M κ γ ∈
        TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp) :=
      (TransitiveModel.mem_powersetIn hFunsM).mpr ⟨TransitiveModel.funsIn_mem hκM hγM, hSubF⟩
    refine ⟨TransitiveModel.funsIn M κ γ,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hBIn⟩, γ, hγ, _, hBIn, rfl, fun f hf => ?_⟩,
      fun B' hB' => ?_⟩
    · rw [TransitiveModel.mem_funsIn hκM hγM]
      exact ⟨fun h => h.2, fun h => ⟨hT hFunsM hf, h⟩⟩
    · obtain ⟨_, _, _, _, hB'In, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hB'Sub := ((TransitiveModel.mem_powersetIn hFunsM).mp hB'In).2
      ext f; constructor
      · intro hf
        rw [TransitiveModel.mem_funsIn hκM hγM]
        exact ⟨hT hFunsM (hB'Sub hf), (hiff f (hB'Sub hf)).mp hf⟩
      · intro hf
        exact (hiff f (hSubF hf)).mpr ((TransitiveModel.mem_funsIn hκM hγM).mp hf).2
  have hSubU : TransitiveModel.funsIn M κ κp ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hκpM).mp hf
    obtain ⟨γ₀, hγ₀κp, hBdd⟩ := hκpReg.2.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) f hfM hfFunc
    let γ := zfSucc γ₀
    have hγκp : γ ∈ κp := zfSucc_mem_of_isCard hκpM hκpCard hWκp hγ₀κp
    have hfγ : ZFSet.IsFunc κ γ f := by
      refine ⟨fun z hz => ?_, hfFunc.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      have hyEq : y = apply f x := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hz).symm
      rw [hyEq]
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_zfSucc.mpr (Or.inr (hBdd x hx))⟩
    obtain ⟨B, hγB, _⟩ := hFFunc.2 γ hγκp
    obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hγB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨γ, hγB⟩, (hiff f hf).mpr hfγ⟩
  have hEach : ∀ γ ∈ κp, HasInjectionIn M (apply F γ) κp := by
    intro γ hγ
    have hγM : γ ∈ M := hT hκpM hγ
    have hγB : ZFSet.pair γ (apply F γ) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hγ)
    obtain ⟨_, _, _, _, hBIn, hp, hiff⟩ := ZFSet.mem_sep.mp hγB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp
    have hApplyEq : apply F γ = TransitiveModel.funsIn M κ γ := by
      have hBSub := ((TransitiveModel.mem_powersetIn hFunsM).mp (hBEq ▸ hBIn)).2
      ext f
      rw [TransitiveModel.mem_funsIn hκM hγM]
      constructor
      · intro hf
        exact ⟨hT hFunsM (hBSub hf), (hiff f (hBSub hf)).mp (hBEq ▸ hf)⟩
      · rintro ⟨hfM, hfFunc⟩
        have hfIn : f ∈ TransitiveModel.funsIn M κ κp :=
          (TransitiveModel.mem_funsIn hκM hκpM).mpr ⟨hfM, fun z hz => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκpCard.1.isTransitive _ hγ hy⟩, hfFunc.2⟩
        exact hBEq.symm ▸ (hiff f hfIn).mpr hfFunc
    rw [hApplyEq]
    have hγκ : HasInjectionIn M γ κ := hasInjectionIn_of_mem_cardSuccIn hκM hγ
    have hFunsSub : TransitiveModel.funsIn M κ κ ⊆
        TransitiveModel.powersetIn M (ZFSet.prod κ κ) := fun f hf => by
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hκM).mp hf
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hfM, hfFunc.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hγM)
      (TransitiveModel.funsIn_mem hκM hκM) hκpM
      (hasInjectionIn_funsIn_of_codomain hκM hγM hκM hγκ)
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hκM)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)) hκpM
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hκM hκM) hFunsSub)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM))
          (TransitiveModel.powersetIn_mem hκM) hκpM
          (hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem hκM hκM) hκM
            (hasInjectionIn_card_prod_self hκM hκCard hWκ))
          (hGCH κ hκM hκCard hWκ)))
  exact hasInjectionIn_trans hFunsM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκpM
    (hasInjectionIn_of_subset hFunsM hSubU)
    (hasInjectionIn_sUnion_of_indexed_card hκpM hκpCard hWκp hκpM (hasInjectionIn_refl hκpM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach)

/-- Under `GCHIn M`, `|(higherSouslinPoset M κ).P| ≤ κ⁺`. -/
lemma hasInjectionIn_higherSouslinPoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (higherSouslinPoset M hκM hκCard hWκ).P (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  let Bin := binSeqsLtIn M κp
  have hBinM : Bin ∈ M := binSeqsLtIn_mem hκpM
  let FκB := TransitiveModel.funsIn M κ Bin
  have hFκBM : FκB ∈ M := TransitiveModel.funsIn_mem hκM hBinM
  -- Map `(α, f) ∈ κp × FκB` to `(α, ran f)` — surjects onto `poset.P`!
  -- So `poset.P` injects into `κp × FκB` by choosing the `W`-least `(α, f)` with `ran f = t`.
  let Dom := ZFSet.prod κp FκB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hκpM hFκBM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hDomM
  -- First show every `p = (α, t) ∈ poset.P` has `f ∈ FκB` with `ran f = t`.
  have hHasSurj : ∀ p ∈ poset.P, ∃ d ∈ Dom, ∃ α ∈ κp, ∃ f ∈ FκB,
      d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f) := by
    intro p hp
    obtain ⟨α, t, rfl, hCond⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
    obtain ⟨e, heM, heInj⟩ := hCond.2.2.2.2.1
    -- Define `f : κ → Bin` sending `ξ ↦ u` if `(u, ξ) ∈ e`, else `∅` (`∅ ∈ t`!).
    let f := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
          (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e)))
      (ZFSet.prod κ t)
    have htM : t ∈ M := hCond.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hfM : f ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
            (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) :=
        (Delta0Pred.bex_const hT hκM
          (Delta0Pred.bex_const hT htM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
                (((Delta0Pred.eq hNe 1 0).spec h0M).and
                  (Delta0Pred.ball_const hT htM
                    (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM htM)
    have hfFunc : ZFSet.IsFunc κ Bin f := by
      refine ⟨fun z hz => ?_, fun ξ hξ => ?_⟩
      · obtain ⟨ξ, hξ, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hCond.2.2.1 hu⟩
      · by_cases hex : ∃ u ∈ t, ZFSet.pair u ξ ∈ e
        · obtain ⟨u, hut, hue⟩ := hex
          refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hut⟩,
            ξ, hξ, u, hut, rfl, Or.inl hue⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, hu't, hp', hcase⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hcase with hu'e | ⟨_, hno⟩
          · exact heInj.2 u' hu't u hut ξ hξ hu'e hue
          · exact (hno u hut hue).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCond.2.2.2.2.2.1⟩,
            ξ, hξ, ∅, hCond.2.2.2.2.2.1, rfl, Or.inr ⟨rfl, hex⟩⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, hu't, hp', hcase⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hcase with hu'e | ⟨h0, _⟩
          · exact (hex u' hu't hu'e).elim
          · exact h0
    have hRanEq : ran f = t := by
      ext u; rw [mem_ran]
      constructor
      · rintro ⟨ξ, hξu⟩
        exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξu)).2
      · intro hut
        obtain ⟨ξ, huξ, _⟩ := heInj.1.2 u hut
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 huξ)).2
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hut⟩,
          ξ, hξκ, u, hut, rfl, Or.inl huξ⟩⟩
    have hfIn : f ∈ FκB := (TransitiveModel.mem_funsIn hκM hBinM).mpr ⟨hfM, hfFunc⟩
    exact ⟨ZFSet.pair α f, ZFSet.pair_mem_prod.mpr ⟨hCond.1, hfIn⟩, α, hCond.1, f, hfIn, rfl,
      by rw [hRanEq]⟩
  have hMatchDef : Definable2 M (fun p d =>
      ∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
        ∃ t ∈ TransitiveModel.powersetIn M Bin,
          p = ZFSet.pair α t ∧ (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
          (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) :=
    (Delta0Pred.bex_const hT hκpM
      (Delta0Pred.bex_const hT hFκBM
        ((Delta0Pred.isPair hT hNe 1 0 3).and
          (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem hBinM)
            ((Delta0Pred.isPair hT hNe 2 0 3).and
              ((Delta0Pred.ball hT 0
                (Delta0Pred.bex_const hT hκM (Delta0Pred.pair_mem hT hNe 0 1 3))).and
               (Delta0Pred.ball_const hT hκM
                (Delta0Pred.ball_const hT hBinM
                  ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
                    (Delta0Pred.mem hNe 0 2)))))))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hMatchIff : ∀ p ∈ poset.P, ∀ d ∈ Dom,
      (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
        ∃ t ∈ TransitiveModel.powersetIn M Bin,
          p = ZFSet.pair α t ∧ (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
          (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ↔
      (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) := by
    intro p hp d hd
    constructor
    · rintro ⟨α, hα, f, hfIn, rfl, t, htIn, rfl, h1, h2⟩
      refine ⟨α, hα, f, hfIn, rfl, ?_⟩
      congr 1
      obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hfIn
      ext u; rw [mem_ran]
      constructor
      · intro hu; obtain ⟨ξ, _, hξu⟩ := h1 u hu; exact ⟨ξ, hξu⟩
      · rintro ⟨ξ, hξu⟩
        obtain ⟨hξ, huB⟩ := ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)
        exact h2 ξ hξ u huB hξu
    · rintro ⟨α, hα, f, hfIn, rfl, rfl⟩
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hfIn
      have hRanIn : ran f ∈ TransitiveModel.powersetIn M Bin :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨ran_mem hfM, fun u hu => by
          obtain ⟨ξ, hξu⟩ := mem_ran.mp hu
          exact (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).2⟩
      refine ⟨α, hα, f, hfIn, rfl, ran f, hRanIn, rfl, fun u hu => ?_,
        fun ξ _ u _ hξu => mem_ran.mpr ⟨ξ, hξu⟩⟩
      obtain ⟨ξ, hξu⟩ := mem_ran.mp hu
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1, hξu⟩
  let g := ZFSet.sep (fun z =>
      ∃ p ∈ poset.P, ∃ d ∈ Dom, z = ZFSet.pair p d ∧
        ∃ ι ∈ θ, ZFSet.pair ι d ∈ W ∧
          (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) ∧
          ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
            ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)))
    (ZFSet.prod poset.P Dom)
  have hgM : g ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ p ∈ poset.P, ∃ d ∈ Dom, z = ZFSet.pair p d ∧
          ∃ ι ∈ θ, ZFSet.pair ι d ∈ W ∧
            (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
              ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
                (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
                (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ∧
            ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
              ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧
                ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
                  (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
                  (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t))) :=
      (DefinablePred.bex_const hT poset.P_mem (DefinablePred.bex_const hT hDomM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
              ((hMatchDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hDomM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                    (hMatchDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem poset.P_mem hDomM)
    refine exists_congr fun p => and_congr_right fun hp =>
      exists_congr fun d => and_congr_right fun hd => and_congr_right fun _ =>
        exists_congr fun ι => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (hMatchIff p hp d hd) ?_
    exact forall_congr' fun ι' => imp_congr_right fun _ =>
      forall_congr' fun d' => imp_congr_right fun hd' => imp_congr_right fun _ =>
        not_congr (hMatchIff p hp d' hd')
  have hgInj : IsInjection poset.P Dom g := by
    refine ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ d _ h1 h2 => ?_⟩
    · obtain ⟨d₀, hd₀Dom, hM₀⟩ := hHasSurj p hp
      obtain ⟨ι₀, hι₀θ, hι₀d₀⟩ := hWSurj d₀ hd₀Dom
      let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ d ∈ Dom, ZFSet.pair ι d ∈ W ∧
        ∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)}
      have hSne : S.Nonempty := ⟨ι₀, hι₀θ, d₀, hd₀Dom, hι₀d₀, hM₀⟩
      let ι := ZFSet.mem_wf.min S hSne
      obtain ⟨hιθ, d, hdDom, hιd, hMd⟩ := ZFSet.mem_wf.min_mem S hSne
      have hMin : ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
          ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) :=
        fun ι' hι' d' hd' hW' hM' =>
          ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', d', hd', hW', hM'⟩ hι'
      refine ⟨d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdDom⟩,
        p, hp, d, hdDom, rfl, ι, hιθ, hιd, hMd, hMin⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', ι', hι'θ, hι'd', hMd', hMin'⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
          hlt | heq | hgt
        · exact (hMin ι' hlt d'
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hd')).2 hι'd' hMd').elim
        · exact heq
        · exact (hMin' ι hgt d hdDom hιd hMd).elim
      exact (isFunction_of_isFunc hWFunc).2 ι d' d (hιEq ▸ hι'd') hιd
    · obtain ⟨_, _, _, _, _, hp1, _, _, _, ⟨α₁, _, f₁, _, rfl, hp1Eq⟩, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, _, _, _, ⟨α₂, _, f₂, _, heq, hp2Eq⟩, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hp1Eq.trans hp2Eq.symm
  have hDomκp : HasInjectionIn M Dom κp :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hκpM hκpM) hκpM
      (hasInjectionIn_prod_map hκpM hFκBM hκpM hκpM (hasInjectionIn_refl hκpM)
        (hasInjectionIn_trans hFκBM (TransitiveModel.funsIn_mem hκM hκpM) hκpM
          (hasInjectionIn_funsIn_of_codomain hκM hBinM hκpM
            (hasInjectionIn_binSeqsLtIn hGCH hκM hκCard hWκ))
          (hasInjectionIn_funsIn_cardSucc hGCH hκM hκCard hWκ)))
      (hasInjectionIn_card_prod_self hκpM hκpCard hWκp)
  exact hasInjectionIn_trans poset.P_mem hDomM hκpM ⟨g, hgM, hgInj⟩ hDomκp

/-- One-step binary splitting extension of a condition `(α, t)` to height `zfSucc α`. -/
lemma exists_step_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ α t : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hCond : IsHigherSouslinCond M κ α t) :
    ∃ t' ∈ M, IsHigherSouslinCond M κ (zfSucc α) t' ∧
      (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair (zfSucc α) t') (ZFSet.pair α t) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hαM : α ∈ M := hT hκpM hCond.1
  have hαOrd : ZFSet.IsOrdinal α := hκpCard.1.mem hCond.1
  have hSuccα : zfSucc α ∈ κp := zfSucc_mem_of_isCard hκpM hκpCard hWκp hCond.1
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅)
    exact mem_zfSucc_self _
  have htM : t ∈ M := hCond.2.1
  have hBinM : binSeqsLtIn M κp ∈ M := binSeqsLtIn_mem hκpM
  let Top0 := ZFSet.sep (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u ∅) (binSeqsLtIn M κp)
  let Top1 := ZFSet.sep (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u {∅}) (binSeqsLtIn M κp)
  have hTop0M : Top0 ∈ M := by
    have hD : Definable1 M (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u ∅) :=
      (Delta0Pred.bex_const hT htM ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex
          (fun | 0 => 0 | n => n)).and (delta0Pred_isExtBin_const h0M 0 1))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
    exact TransitiveModel.sep_mem_of_definable hD hBinM
  have hTop1M : Top1 ∈ M := by
    have hD : Definable1 M (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u {∅}) :=
      (Delta0Pred.bex_const hT htM ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex
          (fun | 0 => 0 | n => n)).and (delta0Pred_isExtBin_const h1M 0 1))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
    exact TransitiveModel.sep_mem_of_definable hD hBinM
  let t' := t ∪ (Top0 ∪ Top1)
  have ht'M : t' ∈ M := TransitiveModel.union_mem htM (TransitiveModel.union_mem hTop0M hTop1M)
  have hExtBinMem : ∀ u ∈ t, dom u = α → ∀ b ∈ zfNat.{u} 2,
      extBin u b ∈ binSeqsLtIn M κp ∧ ZFSet.IsFunc (zfSucc α) (zfNat.{u} 2) (extBin u b) := by
    intro u hut hdom b hb
    obtain ⟨huM, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
    have hβα : β = α := (dom_eq_of_isFunc huFunc).symm.trans hdom
    rw [hβα] at huFunc
    have hExtF := isFunc_extBin huFunc hb
    exact ⟨(mem_binSeqsLtIn hκpM hκpCard.1).mpr
      ⟨extBin_mem huM (hT h2M hb), zfSucc α, hSuccα, hExtF⟩, hExtF⟩
  have hTopInj : ∀ {Top b : ZFSet.{u}}, Top ∈ M → b ∈ zfNat.{u} 2 →
      (∀ v, v ∈ Top ↔ v ∈ binSeqsLtIn M κp ∧ ∃ u ∈ t, dom u = α ∧ v = extBin u b) →
      HasInjectionIn M Top κ := by
    intro Top b hTopM _ hTopSpec
    let g := ZFSet.sep (fun z => ∃ v ∈ Top, ∃ u ∈ t, z = ZFSet.pair v u ∧ u = restrict v α)
      (ZFSet.prod Top t)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ v ∈ Top, ∃ u ∈ t, z = ZFSet.pair v u ∧ u = restrict v α) :=
        (Delta0Pred.bex_const hT hTopM
          (Delta0Pred.bex_const hT htM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              (((Delta0Pred.isRestrict hT hNe 2 0 1).spec hαM).reindex
                (fun | 0 => 0 | 1 => 1 | n => n))))).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hTopM htM)
    have hgInj : IsInjection Top t g := by
      refine ⟨⟨ZFSet.sep_subset, fun v hv => ?_⟩, fun v₁ hv₁ v₂ hv₂ u _ h1 h2 => ?_⟩
      · obtain ⟨_, u, hut, hdom, rfl⟩ := (hTopSpec v).mp hv
        obtain ⟨_, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
        rw [(dom_eq_of_isFunc huFunc).symm.trans hdom] at huFunc
        have hres : restrict (extBin u b) α = u := restrict_extBin_self huFunc
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hut⟩,
          extBin u b, hv, u, hut, rfl, hres.symm⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hr'⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact hr'.trans hres
      · obtain ⟨_, _, _, _, _, hp1, hr1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, hr2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨_, u₁, hu₁t, hd₁, rfl⟩ := (hTopSpec v₁).mp hv₁
        obtain ⟨_, u₂, hu₂t, hd₂, rfl⟩ := (hTopSpec v₂).mp hv₂
        obtain ⟨_, β₁, _, hf₁⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hu₁t)
        obtain ⟨_, β₂, _, hf₂⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hu₂t)
        rw [(dom_eq_of_isFunc hf₁).symm.trans hd₁] at hf₁
        rw [(dom_eq_of_isFunc hf₂).symm.trans hd₂] at hf₂
        rw [← restrict_extBin_self hf₁, ← hr1, hr2, restrict_extBin_self hf₂]
    exact hasInjectionIn_trans hTopM htM hκM ⟨g, hgM, hgInj⟩ hCond.2.2.2.2.1
  have ht'Inj : HasInjectionIn M t' κ :=
    hasInjectionIn_union_of_card hκM hκCard hWκ htM (TransitiveModel.union_mem hTop0M hTop1M)
      hCond.2.2.2.2.1
      (hasInjectionIn_union_of_card hκM hκCard hWκ hTop0M hTop1M
        (hTopInj hTop0M h02 fun _ => ZFSet.mem_sep)
        (hTopInj hTop1M h12 fun _ => ZFSet.mem_sep))
  have hCond' : IsHigherSouslinCond M κ (zfSucc α) t' := by
    refine ⟨hSuccα, ht'M, fun v hv => ?_, fun v hv => ?_, ht'Inj,
      ZFSet.mem_union.mpr (Or.inl hCond.2.2.2.2.2.1), fun v hv β hβ => ?_,
      fun v hv hdom => ?_, fun v hv => ?_, fun γ hγ hγSub hlim hcof b hb hdom hres => ?_⟩
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact hCond.2.2.1 hvt
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · exact ZFSet.sep_subset h0
        · exact ZFSet.sep_subset h1
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact fun z hz => mem_zfSucc.mpr (Or.inr (hCond.2.2.2.1 v hvt hz))
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2]
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2]
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact ZFSet.mem_union.mpr (Or.inl (hCond.2.2.2.2.2.2.1 v hvt β hβ))
      · have hCase : ∀ {b : ZFSet.{u}}, b ∈ zfNat.{u} 2 → ∀ u ∈ t, dom u = α → v = extBin u b →
            restrict v β ∈ t' := by
          intro b hb u hut hdu hveq
          subst hveq
          obtain ⟨_, βu, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
          rw [(dom_eq_of_isFunc huFunc).symm.trans hdu] at huFunc
          rw [dom_extBin huFunc hb] at hβ
          rcases mem_zfSucc.mp hβ with rfl | hβα
          · rw [restrict_extBin_self huFunc]; exact ZFSet.mem_union.mpr (Or.inl hut)
          · rw [restrict_extBin_of_mem hαOrd huFunc hβα]
            exact ZFSet.mem_union.mpr (Or.inl
              (hCond.2.2.2.2.2.2.1 u hut β (dom_eq_of_isFunc huFunc ▸ hβα)))
        rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, hveq⟩ := ZFSet.mem_sep.mp h0
          exact hCase h02 u hut hdu hveq
        · obtain ⟨_, u, hut, hdu, hveq⟩ := ZFSet.mem_sep.mp h1
          exact hCase h12 u hut hdu hveq
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · rcases mem_zfSucc.mp hdom with hdomEq | hdomLt
        · exact ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl
              (ZFSet.mem_sep.mpr ⟨(hExtBinMem v hvt hdomEq ∅ h02).1, v, hvt, hdomEq, rfl⟩)))),
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr
              (ZFSet.mem_sep.mpr ⟨(hExtBinMem v hvt hdomEq {∅} h12).1, v, hvt, hdomEq, rfl⟩))))⟩
        · obtain ⟨h0, h1⟩ := hCond.2.2.2.2.2.2.2.1 v hvt hdomLt
          exact ⟨ZFSet.mem_union.mpr (Or.inl h0), ZFSet.mem_union.mpr (Or.inl h1)⟩
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2] at hdom
          exact (ZFSet.mem_irrefl _ hdom).elim
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2] at hdom
          exact (ZFSet.mem_irrefl _ hdom).elim
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · obtain ⟨w, hwt, hdw, hvw⟩ := hCond.2.2.2.2.2.2.2.2.1 v hvt
        refine ⟨extBin w ∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl
          (ZFSet.mem_sep.mpr ⟨(hExtBinMem w hwt hdw ∅ h02).1, w, hwt, hdw, rfl⟩)))),
          dom_eq_of_isFunc (hExtBinMem w hwt hdw ∅ h02).2,
          fun z hz => subset_extBin w ∅ (hvw hz)⟩
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          exact ⟨extBin u ∅, hv, dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2, fun _ h => h⟩
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          exact ⟨extBin u {∅}, hv, dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2, fun _ h => h⟩
    · have hγα : γ ⊆ α := by
        intro β hβγ
        have hβSucc : β ∈ zfSucc α := hγSub hβγ
        rcases mem_zfSucc.mp hβSucc with rfl | hβα
        · have hSuccIn : zfSucc β ∈ γ := hlim.2.2 β hβγ
          exact (ZFSet.mem_irrefl _ (hγSub hSuccIn)).elim
        · exact hβα
      have hResInT : ∀ β ∈ γ, restrict b β ∈ t := by
        intro β hβγ
        rcases ZFSet.mem_union.mp (hres β hβγ) with ht | htop
        · exact ht
        · have hDomRes : dom (restrict b β) = β := by
            obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
            have hγ'Eq : γ' = γ := (dom_eq_of_isFunc hbFunc).symm.trans hdom
            rw [hγ'Eq] at hbFunc
            exact dom_eq_of_isFunc (isFunc_restrict_bin hbFunc (hlim.1.isTransitive _ hβγ))
          have hDomEqSucc : dom (restrict b β) = zfSucc α := by
            rcases ZFSet.mem_union.mp htop with h0 | h1
            · obtain ⟨_, u, hut, hdu, heq⟩ := ZFSet.mem_sep.mp h0
              rw [heq]; exact dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2
            · obtain ⟨_, u, hut, hdu, heq⟩ := ZFSet.mem_sep.mp h1
              rw [heq]; exact dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2
          have hβEq : β = zfSucc α := hDomRes.symm.trans hDomEqSucc
          exact (ZFSet.mem_asymm (hγα hβγ) (hβEq ▸ mem_zfSucc_self α)).elim
      exact ZFSet.mem_union.mpr
        (Or.inl (hCond.2.2.2.2.2.2.2.2.2 γ hγ hγα hlim hcof b hb hdom hResInT))
  refine ⟨t', ht'M, hCond', (le_higherSouslinPoset_iff hκM hκCard hWκ).mpr
    ⟨hCond', hCond, fun z hz => mem_zfSucc.mpr (Or.inr hz),
      fun u hu => ZFSet.mem_union.mpr (Or.inl hu), fun v hv => ?_⟩⟩
  constructor
  · intro hvt; exact hCond.2.2.2.1 v hvt
  · intro hdom
    rcases ZFSet.mem_union.mp hv with hvt | htop
    · exact hvt
    · have hDomEq : dom v = zfSucc α := by
        rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          exact dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          exact dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2
      exact (ZFSet.mem_irrefl α (hdom (hDomEq ▸ mem_zfSucc_self α))).elim

end HigherSouslinPoset

end TopologyByExample.Forcing
