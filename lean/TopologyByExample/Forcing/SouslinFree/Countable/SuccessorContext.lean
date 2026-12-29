/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorMix

/-!
# A master coordinate above the prescribed prefix

As in the two-step properness proof, canonical names for the iterand and
its order put both sets in the generic elementary submodel. Apply the
preservation property of the iterand there and mix the witnesses below the prefix.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel PPointLimit

namespace Successor

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {J θ N q T H E c : ZFSet.{u}}

/-- Above a generic prefix hitting N, choose the next coordinate to
retain genericity and hit the quotient tables. -/
theorem coordinateAt (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N) (hcN : c ∈ N)
    (hq : IsNGenericIn M.carrier P N q)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H) (ho : P.one = ∅)
    (hj : J ∈ N) (hE : E ∈ N) (hfull : Full J P E)
    (hsub : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ P.P) (hit : HitAt J M P N E H q)
    (ht : T ∈ N) (htn : IsName P.P T) (hproper : IsProperIn M.carrier P)
    (heval : ∀ G (hg : IsGeneric P G) e, Evaluates J G E e →
      Retains J (M.extend P hg).carrier (Q.eval hg) e c (val G H)) :
    ∃ ε, (∀ K, IsGeneric P K → ∀ m ∈ J, ∀ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ val K ε ↔ ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E) ∧
      ∃ S, ZFSet.pair q S ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q S) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        Good J (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) := by
  obtain ⟨ε, hεN, hεn, hv⟩ := row_name h hpN ho hj hE hsub
  have hε (G) (hg : IsGeneric P G) := (hv G hg).2
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q h.mem h.regular h.omega h.elem ha
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q h.mem h.regular h.omega h.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := h.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q h.mem h.regular h.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, Good J (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H) (val G ε) := by
    let V := (M.extend P hg).carrier
    have : TransitiveModel V := (M.extend P hg).model
    have he := elemSubmodel_generic_extension M P h.mem h.regular h.omega hpow h.elem
      hpN hlN hq hg hqg
    have hθ : θ ∈ V := subset_genericExtension P hg.one_mem h.mem
    have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega hpH hg
    have hc : (Q.eval hg).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨A, haN, han, hav G hg⟩
    have hd : (Q.eval hg).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨L, hl, hln, hlv G hg⟩
    have h1 : aleph1In V ∈ θ := by
      rw [proper_preserves_aleph1 M P hproper hg]
      exact h.large
    have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q h.mem h.regular h.omega hp haM han
      hinj hmem hg hr (he.2.2.1 hc) (hav G hg)
    have hhm : val G H ∈ V := ⟨_, hh, hhn, rfl⟩
    have heG : val G ε ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hεN, hεn, rfl⟩
    have hcG : c ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hg.one_mem).mpr
      ⟨_, h.check_mem hoN hcN, isName_check P.one_mem_P _, val_check hg.one_mem c⟩
    have hjG : J ∈ genericSubmodel P N G := 
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, h.check_mem hoN hj, isName_check P.one_mem_P _,
        val_check hg.one_mem _⟩
    have hrows : MeetsSet J (val G ε) ZFSet.omega := by
      refine ⟨fun _ hx ↦ hx, fun m hm ↦ ?_⟩
      obtain ⟨i, hi, hc'⟩ := hfull.meets (h.trans hj) (h.trans hE) hg hm
      exact ⟨i, hi, (hε G hg m hm i hi).mpr hc'⟩
    have hhg (W) (hW : W ∈ genericSubmodel P N G) (hm : MeetsSet J (val G ε) W) :
        ∃ i ∈ W, i ∈ val G H := by
      refine hit G hg hqg W hW ⟨hm.1, fun m hm' ↦ ?_⟩
      obtain ⟨i, hi, he'⟩ := hm.2 m hm'
      exact ⟨i, hi, (hε G hg m hm' i (hm.1 hi)).mp he'⟩
    have main {t : ZFSet.{u}} (htG : t ∈ genericSubmodel P N G) (htQ : t ∈ (Q.eval hg).P) :=
      heval G hg _ (hv G hg) hθ hr h1 hpowQ he hc hd hjG heG hcG hrows hhm hhg htG htQ
    by_cases hv : val G T ∈ (Q.eval hg).P
    · have htG : val G T ∈ genericSubmodel P N G :=
        (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, htn, rfl⟩
      obtain ⟨y, hy, hygen, hyhit⟩ := main htG hv
      exact ⟨y, hygen, fun _ ↦ hy, hyhit⟩
    have htr := heredCardLtIn_isTransitive hθ hr.1
    obtain ⟨t, htN, htQ⟩ := elemSubmodel_witness he.2.2 (φ := .mem 0 1)
      (ρ := fun _ ↦ (Q.eval hg).P) (fun _ ↦ hc)
      ⟨(Q.eval hg).one, htr _ (he.2.2.1 hc) (Q.eval hg).one_mem_P, (Q.eval hg).one_mem_P⟩
    obtain ⟨y, -, hygen, hyhit⟩ := main htN htQ
    exact ⟨y, hygen, fun e ↦ (hv e).elim, hyhit⟩
  obtain ⟨S, hS, hf, hg⟩ := mix M P Q (h.trans hj) h.elem.1 (h.trans ht) htn hh hhn
    (h.trans hεN) hεn
    hq.1 hs
  have hpair : ZFSet.pair q S ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨ε, hε, S, hpair, twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega hp h.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1), hg⟩

end Successor

end TopologyByExample.Forcing.IndexedRows
