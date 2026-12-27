/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Poset.Generic

/-!
# Transport of generic filters by a symmetric relation

A symmetric total relation on conditions that preserves the preorder
can have several images of a condition. These images are equivalent in
the preorder, so they belong to the same generic filters. Taking the
relational image transports generic filters when the relation belongs
to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- A total symmetric relation in the ground model that preserves the forcing
order transports generic filters, with membership equivalent at all related pairs. -/
theorem transfer {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    {R : ZFSet.{u}} (hR : R ∈ M)
    (hsym : ∀ p ∈ P.P, ∀ q ∈ P.P, ZFSet.pair p q ∈ R → ZFSet.pair q p ∈ R)
    (htot : ∀ p ∈ P.P, ∃ q ∈ P.P, ZFSet.pair p q ∈ R)
    (hmono : ∀ p ∈ P.P, ∀ q ∈ P.P, ∀ x ∈ P.P, ∀ y ∈ P.P,
      ZFSet.pair p x ∈ R → ZFSet.pair q y ∈ R → ZFSet.pair p q ∈ P.le → ZFSet.pair x y ∈ P.le)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ H, IsGeneric P H ∧ ∀ p ∈ P.P, ∀ q ∈ P.P, ZFSet.pair p q ∈ R → (p ∈ G ↔ q ∈ H) := by
  let H : Set ZFSet.{u} := {q | q ∈ P.P ∧ ∃ p ∈ G, ZFSet.pair p q ∈ R}
  have hback {p q r : ZFSet.{u}} (hp : p ∈ H) (hq : q ∈ P.P) (hr : r ∈ P.P)
      (hpq : P.Le p q) (hqr : ZFSet.pair q r ∈ R) : r ∈ G := by
    obtain ⟨hpP, x, hx, hxp⟩ := hp
    exact hG.upward hx hr (hmono p hpP q hq x (hG.subset hx) r hr
      (hsym x (hG.subset hx) p hpP hxp) hqr hpq)
  have hup {p q : ZFSet.{u}} (hp : p ∈ H) (hq : q ∈ P.P) (hpq : P.Le p q) : q ∈ H := by
    obtain ⟨r, hr, hqr⟩ := htot q hq
    exact ⟨hq, r, hback hp hq hr hpq hqr, hsym q hq r hr hqr⟩
  refine ⟨H, ⟨⟨fun _ h ↦ h.1, ?_, fun {_ _} ↦ hup, ?_⟩, ?_⟩, ?_⟩
  · obtain ⟨q, hq, hqR⟩ := htot P.one P.one_mem_P
    exact hup ⟨hq, P.one, hG.one_mem, hqR⟩ P.one_mem_P (P.le_one q hq)
  · rintro x y ⟨hx, p, hp, hpx⟩ ⟨hy, q, hq, hqy⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨z, hz, hrz⟩ := htot r (hG.subset hr)
    exact ⟨z, ⟨hz, r, hr, hrz⟩,
      hmono r (hG.subset hr) p (hG.subset hp) z hz x hx hrz hpx hrp,
      hmono r (hG.subset hr) q (hG.subset hq) z hz y hy hrz hqy hrq⟩
  · intro D hDM hD
    let E := dom (R ∩ ZFSet.prod P.P (P.P ∩ D))
    have hEM : E ∈ M := dom_mem (inter_mem hR (prod_mem P.P_mem (inter_mem P.P_mem hDM)))
    have hE : P.IsDense E := by
      intro p hp
      obtain ⟨x, hx, hpx⟩ := htot p hp
      obtain ⟨y, hy, hyx⟩ := hD x hx
      obtain ⟨q, hq, hyq⟩ := htot y hyx.mem_left
      refine ⟨q, mem_dom.mpr ⟨y, ZFSet.mem_inter.mpr ⟨hsym y hyx.mem_left q hq hyq,
        ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.mem_inter.mpr ⟨hyx.mem_left, hy⟩⟩⟩⟩, ?_⟩
      exact hmono y hyx.mem_left x hx q hq p hp hyq (hsym p hp x hx hpx) hyx
    obtain ⟨p, hp, hpE⟩ := hG.meets_dense E hEM hE
    obtain ⟨q, hq⟩ := mem_dom.mp hpE
    obtain ⟨hpq, hprod⟩ := ZFSet.mem_inter.mp hq
    obtain ⟨hqP, hqD⟩ := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp hprod).2
    exact ⟨q, ⟨hqP, p, hp, hpq⟩, hqD⟩
  intro p hp q hq hpq
  exact ⟨fun h ↦ ⟨hq, p, h, hpq⟩,
    fun h ↦ hback h hq hp (P.le_refl q hq) (hsym p hp q hq hpq)⟩

end TopologyByExample.Forcing.RandomEscape
