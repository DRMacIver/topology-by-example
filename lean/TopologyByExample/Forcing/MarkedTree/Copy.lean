/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Protected
public import TopologyByExample.Forcing.FarRelationRows.ProperFormula
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Reflection in copies of an order

Take the image of each dense set and the image of each table on the
first coordinate. The paired master for these images pulls back to the
coded copy, since the isomorphism commutes with the coding map.

The coding argument follows the construction by Claude (Anthropic's AI model)
and Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration PPointLimit PartitionTight NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V}
  {θ K L h δ A q π : ZFSet.{u}}

private theorem keeps_copy (C : IsCopy R Q π) (hm : Model V θ K)
    (hπ : π ∈ K) (hR : R.P ∈ K) (hQ : Q.P ∈ K) (hq : q ∈ R.P)
    (hk : Keeps Q K δ A (apply π q)) : Keeps R K δ A q := by
  intro D hD u hu hud v hv hvq hvu
  let B := ZFSet.sUnion (ZFSet.sUnion D)
  have hb : B ∈ K := hm.sUnion_mem (hm.sUnion_mem hD)
  have he : ∃ x, x ∈ K := ⟨_, hR⟩
  let E := ZFSet.sep (fun z ↦ ∃ a ∈ R.P, ∃ b ∈ B, ∃ c ∈ Q.P,
    ZFSet.pair a b ∈ D ∧ ZFSet.pair a c ∈ π ∧ z = ZFSet.pair c b) (ZFSet.prod Q.P B)
  have hE : E ∈ K := sep_mem_model hm (hm.prod_mem hQ hb) (by bdef he)
  have hδ : δ ∈ B := snd_mem_sUnion_sUnion hud
  have hd : ZFSet.pair (apply π u) δ ∈ E := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨C.map_mem hu, hδ⟩, u, hu, δ, hδ, _, C.map_mem hu, hud,
      (C.pair_iff hu).mpr rfl, rfl⟩
  obtain ⟨a, ha, s, hs, hsa, w, hw, hwv, hws⟩ := hk _ hE _ (C.map_mem hu) hd _ (C.map_mem hv)
    ((C.le_iff v hv q hq).mp hvq) ((C.le_iff v hv u hu).mp hvu)
  obtain ⟨-, t, ht, b, -, c, -, htb, htc, e⟩ := ZFSet.mem_sep.mp hsa
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain rfl := ((C.pair_iff ht).mp htc).symm
  obtain ⟨x, hx, rfl⟩ := C.onto w hw
  exact ⟨_, ha, _, ht, htb, _, hx, (C.le_iff x hx v hv).mpr hwv,
    (C.le_iff x hx t ht).mpr hws⟩

theorem Protected.of_copy (h : Protected V Q) (C : IsCopy R Q π)
    (hd : ∀ θ K L h, IsoPair V θ K L h → R.P ∈ K → apply h R.P = R.P →
      (π ∈ K ∧ apply h π = π) ∧ (Q.P ∈ K ∧ apply h Q.P = Q.P) ∧
        Q.le ∈ K ∧ apply h Q.le = Q.le) : Protected V R := by
  intro θ K L g H hR hf _ _ δ hδ A hA hs hr p hp hpk
  obtain ⟨⟨hπ, hπf⟩, ⟨hQ, hQf⟩, hl, hlf⟩ := hd θ K L g H hR hf
  have hm := H.model₁
  have he : ∃ x, x ∈ K := ⟨_, hR⟩
  have hpk' := elemSubmodel_apply_mem hm.mem hm.regular hm.elem.2.2 hπ hpk
    (isFunction_of_isFunc C.func) ((dom_eq_of_isFunc C.func).symm ▸ hp)
  obtain ⟨q, hqp, hgen, hkeep⟩ := h H hQ hQf hl hlf _ hδ _ hA hs hr _ (C.map_mem hp) hpk'
  obtain ⟨a, ha, rfl⟩ := C.onto q hqp.mem_left
  refine ⟨a, (C.le_iff a ha p hp).mpr hqp, ?_, keeps_copy C hm hπ hR hQ ha hkeep⟩
  intro D hD hsub hden
  let E := ZFSet.sep (fun t ↦ ∃ d ∈ D, ZFSet.pair d t ∈ π) Q.P
  have hE : E ∈ K := sep_mem_model hm hQ (by bdef he)
  have hd' : Q.IsDense E := by
    intro t ht
    obtain ⟨r, hr, rfl⟩ := C.onto _ ht
    obtain ⟨d, hd, hdr⟩ := hden r hr
    exact ⟨_, ZFSet.mem_sep.mpr ⟨C.map_mem (hsub hd), d, hd, (C.pair_iff (hsub hd)).mpr rfl⟩,
      (C.le_iff d (hsub hd) r hr).mp hdr⟩
  obtain ⟨t, ht, htk, hat, hat'⟩ := hgen E hE ZFSet.sep_subset hd'
  obtain ⟨-, d, hd, e⟩ := ZFSet.mem_sep.mp ht
  have hB : ZFSet.sep (fun b ↦ ZFSet.pair b t ∈ π) D ∈ K := sep_mem_model hm hD (by bdef he)
  obtain ⟨b, hbk, hb⟩ := hm.pick hB ⟨d, ZFSet.mem_sep.mpr ⟨hd, e⟩⟩
  obtain ⟨hbd, hbt⟩ := ZFSet.mem_sep.mp hb
  have hb := hsub hbd
  have hg : apply g b ∈ R.P := hf ▸ (H.mem_iff hbk hR).mp hb
  have hb' := (H.mem_iff (hm.pair hbk htk) hπ).mp hbt
  rw [hπf, H.map_pair hbk htk] at hb'
  exact ⟨b, hbd, hbk, (C.le_iff _ ha _ hb).mpr (by rwa [(C.pair_iff hb).mp hbt]),
    (C.le_iff _ ha _ hg).mpr (by rwa [(C.pair_iff hg).mp hb'])⟩

/-- The copy on pairs of ordinals inherits protection. -/
theorem Protected.exists_copy (h : Protected V Q)
    (hQ : code Q ∈ heredCardLtIn V (aleph3In V)) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs (aleph2In V)) r), ∃ π,
      IsCopy (orderPoset (pairs_mem aleph2In_mem) hr ho) Q π ∧
        Protected V (orderPoset (pairs_mem aleph2In_mem) hr ho) := by
  obtain ⟨s, hs, L⟩ := exists_lists hQ
  have C := L.isCopy aleph2In_mem hs
  have hP : (orderPoset (pairs_mem aleph2In_mem) (codedOrder_mem aleph2In_mem hs)
      L.isOrderOn).P = coded s (aleph2In V) := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  refine ⟨_, codedOrder_mem aleph2In_mem hs, L.isOrderOn, _, C, h.of_copy C ?_⟩
  rw [hP]
  exact fun _ _ _ _ H h2 h3 ↦ L.definable hs H h2 h3

end TopologyByExample.Forcing.MarkedTree
