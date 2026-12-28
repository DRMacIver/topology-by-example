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

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- Under `GCHIn M`, `|(higherSouslinPoset M κ).P| ≤ κ⁺`. -/
lemma hasInjectionIn_higherSouslinPoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (higherSouslinPoset M hκM hκCard hWκ).P (cardSuccIn M κ) := by
  have hP := (higherSouslinPoset M hκM hκCard hWκ).P_mem
  have hκp := cardSuccIn_mem hκM
  have hr := isRegularCardinalIn_cardSuccIn hκM hκCard hWκ
  have hκκp := mem_cardSuccIn_of_isOrdinal hκM hκCard.1
  have hB := binSeqsLtIn_mem hκp
  have hF := TransitiveModel.funsIn_mem hκM hB
  -- a condition `(α, t)` is coded by `α` and an enumeration of `t` by `κ`
  refine hasInjectionIn_trans hP (TransitiveModel.prod_mem hκp hF) hκp
    (hasInjectionIn_of_selector (P := fun p d ↦ ∃ α ∈ cardSuccIn M κ,
      ∃ f ∈ TransitiveModel.funsIn M κ (binSeqsLtIn M (cardSuccIn M κ)),
        d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) hP (TransitiveModel.prod_mem hκp hF)
      (by zfdef) (fun p hp ↦ ?_) ?_)
    (hasInjectionIn_prod_of_bounds hκp hr.1.1 (hr.1.1.1.isTransitive _ hr.2) hκp hF
      (hasInjectionIn_refl hκp) (hasInjectionIn_funsIn_of_gch_regular hGCH hκp hr.1 hr.2 hκκp hB
        (hasInjectionIn_binSeqsLtIn hGCH hκM hκCard hWκ)))
  · obtain ⟨α, t, rfl, hα, ht, htB, -, htκ, h0, -⟩ :=
      (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
    obtain ⟨f, hf, hft, hfs⟩ := hasSurjectionIn_of_hasInjectionIn ht hκM h0 htκ
    have hfF := (TransitiveModel.mem_funsIn hκM hB).mpr ⟨hf, isFunc_mono hft htB⟩
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hα, hfF⟩, α, hα, f, hfF, rfl, congrArg _ ?_⟩
    ext u
    exact ⟨fun hu ↦ mem_ran.mpr ((hfs u hu).imp fun _ h ↦ h.2), fun hu ↦
      (mem_ran.mp hu).elim fun _ h ↦ (ZFSet.pair_mem_prod.mp (hft.1 h)).2⟩
  · rintro _ - _ - _ - ⟨α, -, f, -, rfl, rfl⟩ ⟨β, -, g, -, h, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rfl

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
            exact dom_eq_of_isFunc (isFunc_restrict_of_subset hbFunc (hlim.1.isTransitive _ hβγ))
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
