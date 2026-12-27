/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.Lemma
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Examples.GchRegularBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# Binary sequences of bounded length

The set of binary sequences of length less than `κ⁺`, extensions of a sequence by one digit, and
restrictions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-!
## Part 3: Forcing a Normal Binary `κ⁺`-Souslin Tree Preserving Cardinals and `GCH`

Given a regular uncountable cardinal `κ ∈ M` in a model of `GCH`, we define the forcing poset
`higherSouslinPoset M κ` whose conditions are normal binary trees of height `α + 1 < κ⁺`, size
`≤ κ`, and closed under cofinal branches of cofinality `< κ` at every limit level `γ ≤ α`.
-/

section HigherSouslinPoset

lemma zfSucc_mem_of_isCard {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hα : α ∈ κ) :
    zfSucc α ∈ κ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαOrd : ZFSet.IsOrdinal α := hκCard.1.mem hα
  have hsOrd : ZFSet.IsOrdinal (zfSucc α) := isOrdinal_zfSucc hαOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκCard.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    have hWα : ZFSet.omega.{u} ⊆ α := by
      intro n hn
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hnsκ : zfSucc (zfNat.{u} k) ∈ zfSucc α := heq ▸ hWκ (zfNat_mem_omega (k + 1))
      rcases mem_zfSucc.mp hnsκ with hEq | hIn
      · exact hEq ▸ mem_zfSucc_self (zfNat.{u} k)
      · exact hαOrd.isTransitive _ hIn (mem_zfSucc_self (zfNat.{u} k))
    have hαM : α ∈ M := hT hκM hα
    have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    let f := ZFSet.sep (fun z =>
        ∃ x ∈ zfSucc α, ∃ y ∈ α, z = ZFSet.pair x y ∧
          ((x = α ∧ y = ∅) ∨
           (x ∈ ZFSet.omega.{u} ∧ y = zfSucc x) ∨
           (x ≠ α ∧ x ∉ ZFSet.omega.{u} ∧ y = x)))
      (ZFSet.prod (zfSucc α) α)
    have hfM : f ∈ M := by
      have hIsSucc : Delta0Pred M (fun ρ => ρ 0 = zfSucc (ρ 1)) :=
        ((Delta0Pred.mem hNe 1 0).and
          ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)).and
            (Delta0Pred.ball hT 0 ((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2))))).of_iff
          fun ρ _ => by
            simp only [envCons_zero, envCons_succ]
            constructor
            · rintro ⟨h10, hsub, hsup⟩
              ext z; rw [mem_zfSucc]
              exact ⟨fun hz => (hsup z hz).elim Or.inr Or.inl,
                fun h => h.elim (fun h => h ▸ h10) (fun h => hsub z h)⟩
            · intro h; rw [h]
              exact ⟨mem_zfSucc_self _, fun z hz => mem_zfSucc.mpr (Or.inr hz),
                fun z hz => (mem_zfSucc.mp hz).elim Or.inr Or.inl⟩
      have hD : Definable1 M (fun z =>
          ∃ x ∈ zfSucc α, ∃ y ∈ α, z = ZFSet.pair x y ∧
            ((x = α ∧ y = ∅) ∨
             (x ∈ ZFSet.omega.{u} ∧ y = zfSucc x) ∨
             (x ≠ α ∧ x ∉ ZFSet.omega.{u} ∧ y = x))) :=
        (Delta0Pred.bex_const hT (heq ▸ hκM)
          (Delta0Pred.bex_const hT hαM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((((Delta0Pred.eq hNe 2 0).spec hαM).and ((Delta0Pred.eq hNe 1 0).spec h0M)).or
               (((Delta0Pred.mem_const hWM 1).and hIsSucc).or
                ((((Delta0Pred.eq hNe 2 0).spec hαM).not).and
                  (((Delta0Pred.mem_const hWM 1).not).and
                    (Delta0Pred.eq hNe 0 1)))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem (heq ▸ hκM) hαM)
    have hfInj : IsInjection (zfSucc α) α f := by
      refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
      · by_cases hxα : x = α
        · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hWα (zfNat_mem_omega 0)⟩,
            x, hx, ∅, hWα (zfNat_mem_omega 0), rfl, Or.inl ⟨hxα, rfl⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with ⟨_, rfl⟩ | ⟨hxw, _⟩ | ⟨hne, _⟩
          · rfl
          · exact (ZFSet.mem_irrefl α (hWα (hxα ▸ hxw))).elim
          · exact (hne hxα).elim
        · by_cases hxw : x ∈ ZFSet.omega.{u}
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hxw
            have hsα : zfSucc (zfNat.{u} k) ∈ α := hWα (zfNat_mem_omega (k + 1))
            refine ⟨zfSucc (zfNat.{u} k), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hsα⟩,
              zfNat.{u} k, hx, zfSucc (zfNat.{u} k), hsα, rfl,
              Or.inr (Or.inl ⟨zfNat_mem_omega k, rfl⟩)⟩, fun y' hy' => ?_⟩
            obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rcases hc with ⟨h1, _⟩ | ⟨_, rfl⟩ | ⟨_, hnw, _⟩
            · exact (hxα h1).elim
            · rfl
            · exact (hnw (zfNat_mem_omega k)).elim
          · have hxIn : x ∈ α := (mem_zfSucc.mp hx).resolve_left hxα
            refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxIn⟩,
              x, hx, x, hxIn, rfl, Or.inr (Or.inr ⟨hxα, hxw, rfl⟩)⟩, fun y' hy' => ?_⟩
            obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rcases hc with ⟨h1, _⟩ | ⟨hw, _⟩ | ⟨_, _, rfl⟩
            · exact (hxα h1).elim
            · exact (hxw hw).elim
            · rfl
      · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        rcases hc1 with ⟨rfl, rfl⟩ | ⟨hw1, rfl⟩ | ⟨hne1, hnw1, rfl⟩
        · rcases hc2 with ⟨rfl, _⟩ | ⟨_, h0⟩ | ⟨_, hnw2, rfl⟩
          · rfl
          · exact (ZFSet.notMem_empty x₂ (h0.symm ▸ mem_zfSucc_self x₂)).elim
          · exact (hnw2 (zfNat_mem_omega 0)).elim
        · rcases hc2 with ⟨_, h0⟩ | ⟨hw2, hEq⟩ | ⟨_, hnw2, hEq⟩
          · exact (ZFSet.notMem_empty x₁ (h0 ▸ mem_zfSucc_self x₁)).elim
          · have h1 := isOrdinal_omega.mem hw1
            have h2 := isOrdinal_omega.mem hw2
            rcases ZFSet.IsOrdinal.mem_trichotomous h1 h2 with hlt | heq' | hgt
            · have : x₂ ∈ zfSucc x₁ := hEq ▸ mem_zfSucc_self x₂
              rcases mem_zfSucc.mp this with rfl | hgt'
              · exact (ZFSet.mem_irrefl _ hlt).elim
              · exact (ZFSet.mem_asymm hlt hgt').elim
            · exact heq'
            · have : x₁ ∈ zfSucc x₂ := hEq.symm ▸ mem_zfSucc_self x₁
              rcases mem_zfSucc.mp this with rfl | hlt'
              · exact (ZFSet.mem_irrefl _ hgt).elim
              · exact (ZFSet.mem_asymm hgt hlt').elim
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
            exact (hnw2 (hEq ▸ zfNat_mem_omega (k + 1))).elim
        · rcases hc2 with ⟨_, h0⟩ | ⟨hw2, hEq⟩ | ⟨_, _, hEq⟩
          · exact (hnw1 (h0 ▸ zfNat_mem_omega 0)).elim
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
            exact (hnw1 (hEq.symm ▸ zfNat_mem_omega (k + 1))).elim
          · exact hEq
    exact hκCard.2 α hα ⟨f, hfM, heq ▸ hfInj⟩
  · exact (ZFSet.mem_irrefl κ (by
      rcases mem_zfSucc.mp hgt with hEq | hIn
      · exact hEq ▸ hα
      · exact hκCard.1.isTransitive _ hα hIn)).elim

/-- The set of all binary sequences `u : β → 2` with `β ∈ κp` inside `M`. -/
def binSeqsLtIn (M : Set ZFSet.{u}) [TransitiveModel M] (κp : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u)
    (TransitiveModel.powersetIn M (ZFSet.prod κp (zfNat.{u} 2)))

lemma delta0Pred_isFunc_var {M : Set ZFSet.{u}} [TransitiveModel M] :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) (ρ 1) (ρ 2)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 2, ∃ x ∈ ρ 0, ∃ y ∈ ρ 1, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, ZFSet.pair x y ∈ ρ 2 ∧
        ∀ y' ∈ ρ 1, ZFSet.pair x y' ∈ ρ 2 → y' = y)) :=
    (Delta0Pred.ball hT 2 (Delta0Pred.bex hT 1 (Delta0Pred.bex hT 3
      (Delta0Pred.isPair hT hNe 1 0 2)))).and
    (Delta0Pred.ball hT 0 (Delta0Pred.bex hT 2
      ((Delta0Pred.pair_mem hT hNe 1 0 4).and
        (Delta0Pred.ball hT 3
          ((Delta0Pred.pair_mem hT hNe 2 0 5).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

lemma binSeqsLtIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp : ZFSet.{u}} (hκpM : κp ∈ M) : binSeqsLtIn M κp ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u) :=
    (Delta0Pred.bex_const hT hκpM (delta0Pred_isFunc h2M)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκpM h2M))

lemma mem_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp u : ZFSet.{u}} (hκpM : κp ∈ M) (hκpOrd : ZFSet.IsOrdinal κp) :
    u ∈ binSeqsLtIn M κp ↔ u ∈ M ∧ ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u := by
  have h2M : zfNat.{u} 2 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  unfold binSeqsLtIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκpM h2M)]
  constructor
  · rintro ⟨⟨huM, _⟩, hex⟩; exact ⟨huM, hex⟩
  · rintro ⟨huM, β, hβ, hFunc⟩
    refine ⟨⟨huM, fun z hz => ?_⟩, β, hβ, hFunc⟩
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hFunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hκpOrd.isTransitive _ hβ hx, hb⟩

/-- Under `GCHIn M`, for any infinite cardinal `κ ∈ M`, `|binSeqsLtIn M κ⁺| ≤ κ⁺`. -/
lemma hasInjectionIn_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (binSeqsLtIn M (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPow2M : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
    TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
  let F := ZFSet.sep (fun z =>
      ∃ β ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        z = ZFSet.pair β B ∧ ∀ u ∈ binSeqsLtIn M κp, (u ∈ B ↔ ZFSet.IsFunc β (zfNat.{u} 2) u))
    (ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ β ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          z = ZFSet.pair β B ∧ ∀ u ∈ binSeqsLtIn M κp,
            (u ∈ B ↔ ZFSet.IsFunc β (zfNat.{u} 2) u)) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPow2M
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.ball_const hT (binSeqsLtIn_mem hκpM)
              ((Delta0Pred.mem hNe 0 1).iff
                ((delta0Pred_isFunc h2M).reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff
        (fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) |>.toDefinable
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκpM hPow2M)
  have hFFunc : ZFSet.IsFunc κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) F := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hβM : β ∈ M := hT hκpM hβ
    have hFunsSub : TransitiveModel.funsIn M β (zfNat.{u} 2) ⊆ binSeqsLtIn M κp := fun u hu => by
      obtain ⟨huM, huF⟩ := (TransitiveModel.mem_funsIn hβM h2M).mp hu
      exact (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨huM, β, hβ, huF⟩
    have hBIn : TransitiveModel.funsIn M β (zfNat.{u} 2) ∈
        TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr
        ⟨TransitiveModel.funsIn_mem hβM h2M, hFunsSub⟩
    refine ⟨TransitiveModel.funsIn M β (zfNat.{u} 2),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hBIn⟩, β, hβ, _, hBIn, rfl, fun u hu => ?_⟩,
      fun B' hB' => ?_⟩
    · rw [TransitiveModel.mem_funsIn hβM h2M]
      exact ⟨fun h => h.2, fun h => ⟨hT (binSeqsLtIn_mem hκpM) hu, h⟩⟩
    · obtain ⟨_, _, _, _, hB'In, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hB'Sub := ((TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mp hB'In).2
      ext u; constructor
      · intro hu
        rw [TransitiveModel.mem_funsIn hβM h2M]
        exact ⟨hT (binSeqsLtIn_mem hκpM) (hB'Sub hu), (hiff u (hB'Sub hu)).mp hu⟩
      · intro hu
        exact (hiff u (hFunsSub hu)).mpr ((TransitiveModel.mem_funsIn hβM h2M).mp hu).2
  have hSubU : binSeqsLtIn M κp ⊆ ZFSet.sUnion (ran F) := fun u hu => by
    obtain ⟨huM, β, hβ, hFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hu
    obtain ⟨B, hβB, _⟩ := hFFunc.2 β hβ
    obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hβB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨β, hβB⟩, (hiff u hu).mpr hFunc⟩
  have hEach : ∀ β ∈ κp, HasInjectionIn M (apply F β) κp := by
    intro β hβ
    have hβM : β ∈ M := hT hκpM hβ
    have hβB : ZFSet.pair β (apply F β) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hβ)
    obtain ⟨_, _, _, _, hBIn, hp, hiff⟩ := ZFSet.mem_sep.mp hβB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp
    have hApplyEq : apply F β = TransitiveModel.funsIn M β (zfNat.{u} 2) := by
      have hBSub := ((TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mp
        (hBEq ▸ hBIn)).2
      ext u
      rw [TransitiveModel.mem_funsIn hβM h2M]
      constructor
      · intro hu
        exact ⟨hT (binSeqsLtIn_mem hκpM) (hBSub hu), (hiff u (hBSub hu)).mp (hBEq ▸ hu)⟩
      · rintro ⟨huM, huF⟩
        have huBin := (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨huM, β, hβ, huF⟩
        exact hBEq.symm ▸ (hiff u huBin).mpr huF
    rw [hApplyEq]
    have hβκ : HasInjectionIn M β κ := hasInjectionIn_of_mem_cardSuccIn hκM hβ
    have h2κ : HasInjectionIn M (zfNat.{u} 2) κ :=
      hasInjectionIn_of_subset h2M fun z hz => hWκ (isOrdinal_omega.isTransitive _
        (zfNat_mem_omega 2) hz)
    have hβ2κ : HasInjectionIn M (ZFSet.prod β (zfNat.{u} 2)) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hβM h2M) (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map hβM h2M hκM hκM hβκ h2κ)
        (hasInjectionIn_card_prod_self hκM hκCard hWκ)
    have hSubPow : TransitiveModel.funsIn M β (zfNat.{u} 2) ⊆
        TransitiveModel.powersetIn M (ZFSet.prod β (zfNat.{u} 2)) := fun u hu => by
      obtain ⟨huM, huF⟩ := (TransitiveModel.mem_funsIn hβM h2M).mp hu
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hβM h2M)).mpr ⟨huM, huF.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hβM h2M)
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hβM h2M)) hκpM
      (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hβM h2M) hSubPow)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hβM h2M))
        (TransitiveModel.powersetIn_mem hκM) hκpM
        (hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem hβM h2M) hκM hβ2κ)
        (hGCH κ hκM hκCard hWκ))
  exact hasInjectionIn_trans (binSeqsLtIn_mem hκpM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hκpM
    (hasInjectionIn_of_subset (binSeqsLtIn_mem hκpM) hSubU)
    (hasInjectionIn_sUnion_of_indexed_card hκpM hκpCard hWκp hκpM (hasInjectionIn_refl hκpM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach)

/-- One-step binary extension of a sequence `u : β → 2` by `b ∈ 2`: adds `(dom u, b)` to `u`. -/
def extBin (u b : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom u) b) u

lemma extBin_mem {M : Set ZFSet.{u}} [TransitiveModel M] {u b : ZFSet.{u}}
    (hu : u ∈ M) (hb : b ∈ M) : extBin u b ∈ M :=
  TransitiveModel.insert_mem (TransitiveModel.pair_mem (dom_mem hu) hb) hu

lemma subset_extBin (u b : ZFSet.{u}) : u ⊆ extBin u b :=
  fun _ hz => ZFSet.mem_insert_iff.mpr (Or.inr hz)

lemma isFunc_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (zfSucc β) (zfNat.{u} 2) (extBin u b) := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · rw [hdom]
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self β, hb⟩
    · obtain ⟨x, hx, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr hx), hc⟩
  · rcases mem_zfSucc.mp hx with rfl | hxβ
    · refine ⟨b, ZFSet.mem_insert_iff.mpr (Or.inl (by rw [hdom])), fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hyu
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl x (ZFSet.pair_mem_prod.mp (hu.1 hyu)).1).elim
    · obtain ⟨y, hxy, huniq⟩ := hu.2 x hxβ
      refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hy'u
      · rw [hdom] at heq
        exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
      · exact huniq y' hy'u

lemma dom_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    dom (extBin u b) = zfSucc β :=
  dom_eq_of_isFunc (isFunc_extBin hu hb)

lemma extBin_ne {β u : ZFSet.{u}} (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    extBin u (∅ : ZFSet.{u}) ≠ extBin u ({∅} : ZFSet.{u}) := by
  intro heq
  have hmem : ZFSet.pair (dom u) ∅ ∈ extBin u {∅} := by
    rw [← heq]; exact ZFSet.mem_insert_iff.mpr (Or.inl rfl)
  rcases ZFSet.mem_insert_iff.mp hmem with hpair | hinu
  · have h01 : (∅ : ZFSet.{u}) = {∅} := (ZFSet.pair_inj.mp hpair).2
    have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← h01] at h0
    exact ZFSet.notMem_empty ∅ h0
  · have hdom := dom_eq_of_isFunc hu
    rw [hdom] at hinu
    exact ZFSet.mem_irrefl β (ZFSet.pair_mem_prod.mp (hu.1 hinu)).1

lemma restrict_extBin_self {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    restrict (extBin u b) β = u := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict]
  constructor
  · rintro ⟨hz, x, hxβ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
    · exact hzu
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hx, y, rfl⟩

lemma restrict_extBin_of_mem {β γ u b : ZFSet.{u}} (hβOrd : ZFSet.IsOrdinal β)
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hγβ : γ ∈ β) :
    restrict (extBin u b) γ = restrict u γ := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict, mem_restrict]
  constructor
  · rintro ⟨hz, x, hxγ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β (hβOrd.isTransitive _ hγβ ((ZFSet.pair_inj.mp heq).1 ▸ hxγ))).elim
    · exact ⟨hzu, x, hxγ, y, rfl⟩
  · rintro ⟨hzu, x, hxγ, y, rfl⟩
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hxγ, y, rfl⟩

lemma isFunc_restrict_bin {α β u : ZFSet.{u}}
    (hu : ZFSet.IsFunc α (zfNat.{u} 2) u) (hβα : β ⊆ α) :
    ZFSet.IsFunc β (zfNat.{u} 2) (restrict u β) := by
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · obtain ⟨hzu, x, hxβ, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hxβ, (ZFSet.pair_mem_prod.mp (hu.1 hzu)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := hu.2 x (hβα hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' =>
      huniq y' (pair_mem_restrict.mp hy').1⟩

lemma restrict_subset_self {f a : ZFSet.{u}} : restrict f a ⊆ f :=
  fun _ hz => (mem_restrict.mp hz).1

lemma restrict_eq_self_of_isFunc {α c u : ZFSet.{u}} (hu : ZFSet.IsFunc α c u) :
    restrict u α = u := by
  ext z; rw [mem_restrict]
  exact ⟨fun h => h.1, fun hz => by
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hz)
    exact ⟨hz, x, hx, y, rfl⟩⟩

lemma restrict_eq_of_subset_isFunc {α β c u v : ZFSet.{u}}
    (hu : ZFSet.IsFunc α c u) (hv : ZFSet.IsFunc β c v) (huv : u ⊆ v) :
    restrict v α = u := by
  ext z; rw [mem_restrict]
  constructor
  · rintro ⟨hzv, x, hxα, y, rfl⟩
    obtain ⟨y', hxy', _⟩ := hu.2 x hxα
    have hyEq : y = y' := (isFunction_of_isFunc hv).2 x y y' hzv (huv hxy')
    exact hyEq ▸ hxy'
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨huv hzu, x, hx, y, rfl⟩

end HigherSouslinPoset

end TopologyByExample.Forcing
