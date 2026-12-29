/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Fusion
import TopologyByExample.Forcing.CompactChains.Order

/-!
# Preservation of remainder closure by the compact point forcing

Run the fusion on the tasks supplied by the chosen elementary submodel.
The terminal points of this submodel give one countable set available to
all further extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

open TreePoset NoNewReals

/-- Deciding sufficiently many members of the table settles the closure requirement. -/
theorem exists_settles (S : Prepared V R k I) (hT : T.Good V) (hc : T.Close V)
    (hJ : Joint V T R k I) (hp : p ∈ T.R) (hD : IsFamily S.setting.poset T.X D)
    (hq : q ∈ S.setting.poset.P) (hl : T.Reaches S.setting.poset p D q) :
    ∃ r, S.setting.poset.Le r q ∧ T.Settles S.setting.poset p D r := by
  obtain ⟨θ, K, hK, hqK, h0, A, hA, -, hac, hh, href⟩ := exists_tasks S hT hc hp hJ hD hq hl
  have hpk : p ∈ T.K := (ZFSet.mem_sdiff.mp (hT.rem ▸ hp)).1
  obtain ⟨b, hb, hpb⟩ := hT.cover p hpk
  obtain ⟨U, hU, -⟩ := href b hb hpb
  obtain ⟨r, hr, h⟩ := Fusion.exists_fused S hT hD hq hK hqK h0 hA hac hU hh
  have hx := inter_mem hT.x_mem hK.elem.1
  refine ⟨r, hr, _, hx, fun _ hu ↦ (ZFSet.mem_inter.mp hu).1,
    isCountableIn_of_subset hx hK.elem.1 (fun _ hu ↦ (ZFSet.mem_inter.mp hu).2) hK.elem.2.1,
    fun b hb hpb s hs hsr ↦ ?_⟩
  obtain ⟨W, hW, hsub⟩ := href b hb hpb
  obtain ⟨v, hv, hvK, hvW, hrv⟩ := h W hW
  exact ⟨s, hs, .refl hs, v, ZFSet.mem_inter.mpr ⟨hv, hvK⟩, hsub hvW, hD.down hrv hsr⟩

/-- The point stage of every jointly prepared pair preserves closure. -/
theorem close_of_points (T : Space.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier)
    (A : Presentation Q) (hT : T.Good N.carrier) (hc : T.Close N.carrier)
    (hJ : Joint N.carrier T A.R A.k A.I) (G : Set ZFSet.{u}) (hG : IsGeneric Q G) :
    T.Close (N.extend _ hG).carrier := by
  obtain ⟨G', hG', he⟩ := A.coding.copy.exists_extend hG
  have ht := A.S.totallyProper A.ready.ch A.ready.close A.ready.noFree A.ready.supplied
  have key {U U' : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel U'] (e : U = U')
      (h : T.Close U) : T.Close U' := e ▸ h
  exact key he (Space.close_extend hT.toInternal hG'
    (proper_preserves_aleph1 _ _ ht.isProperIn hG')
    fun _ hp _ hD _ hq hl ↦ exists_settles A.ready hT hc hJ hp hD hq hl)

end TopologyByExample.Forcing.Tracked
