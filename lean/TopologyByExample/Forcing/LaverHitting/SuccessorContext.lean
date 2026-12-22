/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorMix
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# A master coordinate above the prescribed prefix

As in the two-step properness proof, canonical names for the iterand and
its order put both sets in the generic elementary submodel. Apply the Laver
master theorem there and mix the witnesses below the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q T H : ZFSet.{u}}

/-- Above a generic prefix hitting N, choose the next coordinate to
retain genericity and hit the quotient tables. -/
theorem coordinate (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N)
    (hq : IsNGenericIn M.carrier P N q)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H) (hit : HitAt M P N H q)
    (ht : T ∈ N) (htn : IsName P.P T)
    (heval : ∀ G (hg : IsGeneric P G), Q.eval hg = laverPoset (M.extend P hg).carrier) :
    ∃ S, ZFSet.pair q S ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q S) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) := by
  obtain ⟨A, -, han, -, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q h.mem h.regular h.omega h.elem ha
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q h.mem h.regular h.omega h.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := h.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q h.mem h.regular h.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, Good (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H) := by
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
    rw [heval G hg] at hc hd ⊢
    have C : Context V θ (genericSubmodel P N G) := ⟨hθ, hr, h.omega, he, hc, hd⟩
    have hhm : val G H ∈ V := ⟨_, hh, hhn, rfl⟩
    have hhg : Hits (genericSubmodel P N G) (val G H) := hit G hg hqg
    by_cases hv : val G T ∈ (laverPoset V).P
    · have htG : val G T ∈ genericSubmodel P N G :=
        (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, htn, rfl⟩
      obtain ⟨y, hy, hygen, hyhit⟩ := C.master hhm hhg htG (mem_laverP.mp hv)
      exact ⟨y, hygen, fun _ ↦ hy, hyhit⟩
    obtain ⟨y, -, hygen, hyhit⟩ := C.master hhm hhg C.one (mem_laverP.mp (laverPoset V).one_mem_P)
    exact ⟨y, hygen, fun e ↦ (hv e).elim, hyhit⟩
  obtain ⟨S, hS, hf, hg⟩ := mix M P Q h.elem.1 (h.trans ht) htn hh hhn hq.1 hs
  have hpair : ZFSet.pair q S ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨S, hpair, twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega hp h.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1), hg⟩

end TopologyByExample.Forcing.LaverHitting.Successor
