/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Complete
public import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Simultaneous masters for a single compact family

Induct on the rank of the chain. The induction hypothesis lets one
cross a proper segment inside a later model. Conversely, the descent
then crosses the entire chain while keeping an arbitrary external
promise. This suffices for the countable catch used inside a later model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.PointSetting

open PointProduct.Single (Total masters masters_model)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals Chains

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T p : ZFSet.{u}}
variable (S : PointSetting V R k I)

include S

/-- Simultaneous total masters of a chain can keep any given promise. -/
theorem catches_masters (hCH : CHIn V) (hF : NoFree V R) (hC : Close V R k I)
    (hP : Pointed V R k I) (hT : IsChain V θ T)
    (hQ : ∀ K ∈ T, S.poset.P ∈ K) (hL : ∀ K ∈ T, S.poset.le ∈ K)
    (hp : p ∈ S.poset.P) (hpT : ∀ K ∈ T, p ∈ K) :
    Catches V R k I (masters S.poset.P S.poset.le T) p := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing T p with
  | ind ρ ih =>
  subst hρ
  intro f hf
  obtain ⟨hfV, -, hfp⟩ := mem_proms.mp hf
  by_cases hne : ∃ K, K ∈ T
  swap
  · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, fun K hK ↦ (hne ⟨K, hK⟩).elim⟩, .refl,
      hfp.2.mono fun _ _ _ h _ ↦ ⟨h, fun _ h h' ↦ (h' h).elim⟩⟩
  have ha : Advances S T := by
    refine advances S hT hCH hL ?_
    intro K hK r hr hrK W hW hg
    let U := ZFSet.sep (fun L ↦ r ∈ L) (T ∩ K)
    have hm {L} : L ∈ U ↔ (L ∈ T ∧ L ∈ K) ∧ r ∈ L := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hM := hT.model K hK
    have hu : U ∈ K := hM.sep (hT.coherent K hK) (PureDelta0.mem 1 0) [r]
      (by simpa using hrK) fun _ _ ↦ Iff.rfl
    have hu' : IsChain V θ U := (hT.below hK).containing (trans S.poset.P_mem hr)
    have hj := ih _ (lt_of_le_of_lt (ZFSet.rank_mono fun _ h ↦ (hm.mp h).1.2)
      (ZFSet.rank_lt_of_mem hK)) hu' (fun L h ↦ hQ L (hm.mp h).1.1)
      (fun L h ↦ hL L (hm.mp h).1.1) hr (fun _ h ↦ (hm.mp h).2) rfl
    have h0 : ∅ ∈ Model.height V K := ZFSet.mem_inter.mpr
      ⟨elemSubmodel_empty_mem hM.mem hM.regular hM.omega hM.elem.2.2 ⟨r, hrK⟩,
        omega_subset_aleph1In ZFSet.omega_zero⟩
    obtain ⟨s, hs, hsK, hl, hw⟩ := S.exists_step_of_promises hCH hM (hL K hK) hr hrK
      (masters_model S.poset hM (hQ K hK) (hL K hK) hu) ZFSet.sep_subset hj h0 hW hg
    obtain ⟨hs, hmaster⟩ := ZFSet.mem_sep.mp hs
    exact ⟨s, hsK, S.le_iff.mpr ⟨hs, hr, hl⟩, hw,
      fun L hL hLK hrL ↦ hmaster L (hm.mpr ⟨⟨hL, hLK⟩, hrL⟩)⟩
  obtain ⟨K, hK⟩ := hne
  have hM := hT.model K hK
  have h0 : ∅ ∈ Model.height V (ZFSet.sUnion T) := ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sUnion.mpr ⟨K, hK, elemSubmodel_empty_mem hM.mem hM.regular hM.omega
      hM.elem.2.2 ⟨p, hpT K hK⟩⟩, omega_subset_aleph1In ZFSet.omega_zero⟩
  have hr : Ready S.poset.P S.poset.le T p :=
    ⟨hp, ZFSet.mem_sUnion.mpr ⟨K, hK, hpT K hK⟩, fun L hL ↦ .inl (hpT L hL)⟩
  obtain ⟨β, hβ, hb⟩ := S.exists_bound hC hfV hfp
  obtain ⟨γ, hγ, hβγ, hδγ⟩ := exists_aleph1In_upper hβ (union_height_mem hT)
  obtain ⟨x, hx, hγx⟩ := S.exists_at hγ
  obtain ⟨O, hO, hi, b, hb', hOb, τ, hτ, hτb⟩ := hP x hx
  obtain ⟨r, hresp, Y, hY, hYO, hg, hk⟩ := refine_at S hT hF ha hr hr.2.1 hO hx hi
    (fun _ h ↦ S.at_anti (hδγ h) hγx) h0 hfV (hb _ hx (S.at_le hβγ hβ hγx))
  obtain ⟨q, hq, hqr, hw⟩ := complete S hT hF hC ha hresp.1 h0 hY hg hb'
    (S.mono hY hO hb' hYO hOb) hτ hτb
  have hle := (S.le_iff.mp hqr).2.2
  exact ⟨q, hq, (S.le_iff.mp (hqr.trans hresp.2.2.1)).2.2,
    hk.follows ((mem_ctbl aleph1In_mem).mp (mem_conds hqr.mem_left).1).2.1
      fun ξ hξ hn ↦ ⟨hw ξ hξ hn, hle.2.2.1 ξ hξ hn⟩⟩

/-- **Chain masters for a single compact family.** -/
theorem chainMasters (hCH : CHIn V) (hF : NoFree V R) (hC : Close V R k I)
    (hP : Pointed V R k I) : ChainMasters S.poset := by
  intro θ T p hT _ hQ hL hp hpT
  obtain ⟨f, hf⟩ := S.exists_promise
  obtain ⟨q, hq, hle, -⟩ := S.catches_masters hCH hF hC hP hT hQ hL hp hpT f hf
  obtain ⟨hq, h⟩ := ZFSet.mem_sep.mp hq
  exact ⟨q, S.le_iff.mpr ⟨hq, hp, hle⟩, fun K hK ↦ (h K hK).generic hq⟩

end TopologyByExample.Forcing.CompactPoints.PointSetting
