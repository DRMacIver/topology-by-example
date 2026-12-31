/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.ChangeTower
public import TopologyByExample.Forcing.GradedFull.Keep

/-!
# Changing the tower for guarded conditions

A list may come from outside the model even when its hit set belongs to the model.
Replace it by the largest list with the same hits, which is defined from that hit set.
Then we can change the tower while retaining a hit set in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T B B' L δ : ZFSet.{u}}

/-- A hit set in the model has a presentation by a list in the model. -/
theorem exists_list_of_hitSet_mem (hT : T ∈ V) (hB : B ∈ V) (hN : N ∈ V) (hδ : δ ∈ V)
    (hH : hitSet V T B N δ L ∈ V) :
    ∃ L' ∈ V, hitSet V T B N δ L = hitSet V T B N δ L' := by
  let H := hitSet V T B N δ L
  let R (p) := ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ a ∈ aleph1In V,
    ∀ m ∈ ZFSet.omega.{u}, p = ZFSet.pair n (ZFSet.pair k (ZFSet.pair a m)) →
      ∀ x ∈ ZFSet.omega.{u}, ∀ i ∈ aleph1In V, ∀ z ∈ ZFSet.omega.{u}, ∀ E ∈ finSets V,
        Tup x i z E ∈ N → Below B δ (insert x x) i z → k ⊆ x → Near T a m E →
          ZFSet.pair n (Tup x i z E) ∈ H
  let L' := ZFSet.sep R (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega
    (ZFSet.prod (aleph1In V) ZFSet.omega)))
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hL' : L' ∈ V := by
    have hE := finSets_mem (N := V)
    have hh : H ∈ V := hH
    unfold L' R Tup Below
    exact sep_mem_of_definable (by zfdef [definable_near hT])
      (prod_mem hω (prod_mem hω (prod_mem h1 hω)))
  refine ⟨L', hL', ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
  · obtain ⟨hp, n, hn, x, hx, i, hi, z, hz, E, hE, rfl, hu, hb, k, hk, a, ha, m, hm, hL, h⟩ :=
      ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨hp, n, hn, x, hx, i, hi, z, hz, E, hE, rfl, hu, hb, k, hk,
      a, ha, m, hm, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn,
        ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr ⟨ha, hm⟩⟩⟩, ?_⟩, h⟩
    intro n' hn' k' hk' a' ha' m' hm' he y hy j hj t ht F hF hv hβ hky hnear
    exact pair_mem_hitSet.mpr ⟨hn', mem_graded.mpr ⟨hy, hj, ht, hF⟩, hv, hβ, k', hk',
      a', ha', m', hm', he ▸ hL, hky, hnear⟩
  · obtain ⟨-, n, hn, x, hx, i, hi, z, hz, E, hE, rfl, hu, hb, k, hk, a, ha, m, hm, hL, h⟩ :=
      ZFSet.mem_sep.mp hp
    exact (ZFSet.mem_sep.mp hL).2 n hn k hk a ha m hm rfl x hx i hi z hz E hE hu hb h.1 h.2

/-- Guarded conditions for one tower suffice for any other tower with the same row at
the height, provided every row of either tower almost contains a later row of the other. -/
theorem oneStep_of_refinesRows {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (hT : T ∈ M.carrier) (hB : B ∈ N) (hB' : B' ∈ N)
    (h : RefinesRows (aleph1In M.carrier) B B')
    (h' : RefinesRows (aleph1In M.carrier) B' B)
    (hδ : ∀ k ∈ ZFSet.omega, ZFSet.pair (Model.height M.carrier N) k ∈ B' ↔
      ZFSet.pair (Model.height M.carrier N) k ∈ B)
    (hs : ∀ L' ∈ M.carrier,
      OneStep M.carrier Q θ N (graded M.carrier) (rows M.carrier) (rel M.carrier T)
        (hitSet M.carrier T B' N (Model.height M.carrier N) L')) :
    OneStep M.carrier Q θ N (graded M.carrier) (rows M.carrier) (rel M.carrier T)
      (hitSet M.carrier T B N (Model.height M.carrier N) L) := by
  intro hc hP hl hpow hh p hpN hp
  have hm := hc.model
  obtain ⟨L', hL', he⟩ := exists_list_of_hitSet_mem hT (hm.trans hB) hm.elem.1
    (trans aleph1In_mem hm.height_mem) hc.hits
  rw [he] at hh ⊢
  have hc' := ctx_of_model hm hT (hm.trans hB') hL' hc.index hc.rows hc.rel
  have hh' := (h'.reduction hm hB' hB fun k hk ↦ (hδ k hk).mp).hits hm hc.index hh
  obtain ⟨q, hq, hg, hg'⟩ := hs L' hL' hc' hP hl hpow hh' p hpN hp
  exact ⟨q, hq, hg, (h.reduction hm hB hB' fun k hk ↦ (hδ k hk).mpr).guard hm hc.index hP hg'⟩

end TopologyByExample.Forcing.GradedFull
