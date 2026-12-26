/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.FixedLimit
public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Successor stages for one set of natural numbers

If the iterand at a successor stage preserves the interpretation of a fixed name, then the extension
property of master conditions for this name passes to the next stage.

The argument follows the proof for all sets of natural numbers in `SouslinFree/Countable`, which
adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under
the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting.At

open IndexedRows
open ProperPreservation (RowPreservingAt)

section Coordinate

open Successor TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q T H E c : ZFSet.{u}}

/-- Above a generic prefix hitting N, choose the next coordinate to
retain genericity and hit the quotient tables. -/
theorem coordinate (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N) (hcN : c ∈ N)
    (hq : IsNGenericIn M.carrier P N q)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H) (ho : P.one = ∅)
    (hE : E ∈ N) (hfull : Full ZFSet.omega P E)
    (hsub : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ P.P)
    (hit : HitAt ZFSet.omega M P N E H q)
    (ht : T ∈ N) (htn : IsName P.P T) (hproper : IsProperIn M.carrier P)
    (heval : ∀ G (hg : IsGeneric P G) e, Evaluates G E e →
      RowPreservingAt (M.extend P hg).carrier (Q.eval hg) e c (val G H)) :
    ∃ ε, (∀ K, IsGeneric P K → ∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ val K ε ↔ ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E) ∧
      ∃ S, ZFSet.pair q S ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q S) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        Good ZFSet.omega (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H)
          (val G ε) := by
  have hω := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hE⟩
  obtain ⟨ε, hεN, hεn, hv⟩ := row_name h hpN ho hω hE hsub
  have hε (G) (hg : IsGeneric P G) := (hv G hg).2
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q h.mem h.regular h.omega h.elem ha
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q h.mem h.regular h.omega h.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := h.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q h.mem h.regular h.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, Good ZFSet.omega (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H)
        (val G ε) := by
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
    have hrows : MeetsSet (val G ε) ZFSet.omega := by
      refine ⟨fun _ hx ↦ hx, fun m hm ↦ ?_⟩
      obtain ⟨i, hi, hc'⟩ := hfull.meets omega_mem (h.trans hE) hg hm
      exact ⟨i, hi, (hε G hg m hm i hi).mpr hc'⟩
    have hhg (W) (hW : W ∈ genericSubmodel P N G) (hm : MeetsSet (val G ε) W) :
        ∃ i ∈ W, i ∈ val G H := by
      refine hit G hg hqg W hW ⟨hm.1, fun m hm' ↦ ?_⟩
      obtain ⟨i, hi, he'⟩ := hm.2 m hm'
      exact ⟨i, hi, (hε G hg m hm' i (hm.1 hi)).mp he'⟩
    have main {t : ZFSet.{u}} (htG : t ∈ genericSubmodel P N G) (htQ : t ∈ (Q.eval hg).P) :=
      heval G hg _ (hv G hg) hθ hr h1 hpowQ he hc hd heG hcG hrows hhg htG htQ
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
  obtain ⟨S, hS, hf, hg⟩ := mix M P Q omega_mem h.elem.1 (h.trans ht) htn hh hhn (h.trans hεN) hεn
    hq.1 hs
  have hpair : ZFSet.pair q S ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨ε, hε, S, hpair, twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega hp h.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1), hg⟩

end Coordinate

section Successor

open TransitiveModel PPointLimit Successor
open LaverHitting (name_later predecessor prescribed)
open LaverHitting.Successor (stage steps)

/-- A master condition extends through a successor stage whose iterand is
row preserving, with conditional comparison for the continuation. -/
theorem extension_succ {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hproper : CSIterAllProper M spec) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ κ)
    {E c τ : ZFSet.{u}}
    (hrow : ∀ K (hK : IsGeneric (stage spec hγ) K) e, Evaluates K E e →
      RowPreservingAt (M.extend _ hK).carrier ((csIterStageQ M spec hγ).eval hK) e c (val K τ))
    (ih : ExtendsAt M spec E c τ (ZFSet.mem_insert_of_mem _ hγ)) :
    ExtendsAt M spec E c τ (ZFSet.mem_insert_of_mem _ hγ1) := by
  intro θ N β q p hθ hr hw hpow hel hA hL hcN hβ hsub hbn hE hq hqg hh hn hhit hpn hp
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hs := ZFSet.mem_insert_of_mem κ hγ1
  have h : Model M.carrier θ N := ⟨hθ, hr, hw, hel⟩
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hq, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hhit⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal spec hβ).isTransitive _ hx hz'
    exact hxg
  have hgn := predecessor h (csIter_reflect_ord spec hθ hr h.omega hel hs hA)
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨ha, hl, hw'⟩ := csIter_reflect_stage spec hθ hr hs hpow hel hA hL hi hgs hgn
  obtain ⟨hb, hc, hw''⟩ := csIter_reflect_twoStep spec hθ hr h.omega hs hpow hel hA hL
    (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hm, hhit'⟩ := ih hθ hr hw hw' hel ha hl hcN hβ hbg hbn hE hq hqg hh hn hhit
    (h.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨T, ht, htn, hte⟩ := prescribed spec hγ hs h hgn hpn hp
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem hθ hr h.omega hel.2.2 ⟨_, ha⟩
  have hn' : IsName (stage spec hγ).P τ := name_later hbg hn
  have hE' := hE.later hi hbg
  obtain ⟨ε, hε, S, hpair, hgen, hgood⟩ := coordinate (csIterStageQ M spec hγ) h hw'' hb hc ha hl
    ho hcN
    hm.2.1 hh hn' rfl hE'.mem hE'.full hE'.sub hhit' ht htn
    (csIter_isProper_of_shelahIH spec hi (csIter_shelah_extension spec hproper hi)) hrow
  exact ⟨_, master spec hγ hs h hgn hb hβ hbg hp hm hte hpair hgen hgood,
    hit spec hγ hs h hpow hgn hA hL hb hh hn' hE' hε hpair hgood⟩

/-- In an iteration of limit length whose iterands preserve the rows named by E, master
conditions extend between any two stages. -/
theorem conditionalExtension_of_rows {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) {E c τ : ZFSet.{u}}
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K) e, Evaluates K E e →
      RowPreservingAt (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e c
        (val K τ))
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ExtendsAt M S E c τ hα :=
  extension_of_succ S hlim (fun γ hγ ↦ extension_succ S hproper hγ (hlim γ hγ) (hrow γ hγ)) hα

end Successor

end TopologyByExample.Forcing.RowHitting.At
