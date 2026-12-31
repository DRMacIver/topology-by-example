/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Promise
public import TopologyByExample.Forcing.Combinatorics.Pseudointersection

/-!
# The generic pseudointersection

Consider a generic filter for the promise poset and a larger model
containing the filter. If the coded family forms a tower in that larger
model, finite intersections are infinite. The union of the finite
approximations is then infinite and almost contained in each member of
the tower, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel

variable {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V]
  {W T c g : ZFSet.{u}} (hW : W ∈ N) (hc : c ∈ N) (hg : g ∈ N)
  {G : Set ZFSet.{u}} (hG : IsGeneric (promise hW hc hg) G)

include hG in
private theorem eventually_promised {α : ZFSet.{u}} (hα : α ∈ W) :
    ∃ k ∈ ZFSet.omega, ∀ t B, ZFSet.pair t B ∈ G → ∀ n ∈ t, k ∈ n → InSection c g n α := by
  have ha := trans hW hα
  have hw := finSubsetsIn_mem (omega_mem (M := N))
  have hf := finSubsetsIn_mem hW
  obtain ⟨_, hp, s, hs, F, _, rfl, haF⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ s ∈ finSubsetsIn N ZFSet.omega, ∃ F ∈ finSubsetsIn N W,
      p = ZFSet.pair s F ∧ α ∈ F) (by zfdef) (by
        intro p hp
        obtain ⟨t, ht, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hp)
        have hF := insert_mem_finSubsetsIn hW hα hB
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, hF⟩, (promise_le hW hc hg).mpr
          ⟨ht, hF, ht, hB, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
            fun _ h hn ↦ (hn h).elim⟩, t, ht, _, hF, rfl, ZFSet.mem_insert _ _⟩)
  obtain ⟨k, hk, hsk⟩ := finSubset_omega_bounded hs
  refine ⟨k, hk, fun t B ht n hn hkn ↦ ?_⟩
  obtain ⟨r, hr, hrs, hrt⟩ := hG.directed hp ht
  obtain ⟨u, -, A, -, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr)
  have htu := ((promise_le hW hc hg).mp hrt).2.2.2.2.1
  exact ((promise_le hW hc hg).mp hrs).2.2.2.2.2.2 n (htu hn)
    (fun h ↦ ZFSet.mem_asymm hkn (hsk n h)) α haF

include hG in
private theorem arbitrarily_large (h0 : ∃ α, α ∈ W) (hT : IsTowerIn V W T)
    (he : ∀ α ∈ W, ∀ n ∈ ZFSet.omega, InSection c g n α ↔ n ∈ apply T α)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    ∃ s ∈ finSubsetsIn N ZFSet.omega, ∃ F ∈ finSubsetsIn N W,
      ZFSet.pair s F ∈ G ∧ ∃ n ∈ s, k ∈ n := by
  have hw := omega_mem (M := N)
  have hkN := trans hw hk
  have hWf := finSubsetsIn_mem hW
  have hwf := finSubsetsIn_mem hw
  obtain ⟨_, hp, s, hs, F, hF, rfl, h⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ s ∈ finSubsetsIn N ZFSet.omega, ∃ F ∈ finSubsetsIn N W,
      p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) (by zfdef) (by
        intro p hp
        obtain ⟨t, ht, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hp)
        have hb := subset_of_mem_finSubsetsIn hW hB
        obtain ⟨α, ha, j, hj, h⟩ := hT.exists_almostSubset h0 (finite_of_mem_finSubsetsIn hW hB)
          fun _ hx ↦ hb hx
        obtain ⟨m, hm, hmax⟩ := omega_max hk hj
        obtain ⟨n, hn, hmn⟩ := (hT.2.2.1 α ha).2 m hm
        have hn' := (hT.2.2.1 α ha).1 hn
        obtain ⟨hkn, hjn⟩ := hmax n hn' hmn
        have hs := insert_mem_finSubsetsIn hw hn' ht
        refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, hB⟩, (promise_le hW hc hg).mpr
          ⟨hs, hB, ht, hB, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h,
            fun x hx hxt β hβ ↦ ?_⟩, _, hs, _, hB, rfl, n, ZFSet.mem_insert _ _, hkn⟩
        obtain rfl := (ZFSet.mem_insert_iff.mp hx).resolve_right hxt
        exact (he β (hb hβ) _ hn').mpr (h _ hn hjn β hβ))
  exact ⟨s, hs, F, hF, hp, h⟩

include hG in
/-- A generic filter provides a pseudointersection for any tower named by the table. -/
theorem not_tower (hNV : N ⊆ V) (hG' : genericSet (promise hW hc hg) G ∈ V)
    (h0 : ∃ α, α ∈ W)
    (he : ∀ α ∈ W, ∀ n ∈ ZFSet.omega, InSection c g n α ↔ n ∈ apply T α) :
    ¬ IsTowerIn V W T := by
  intro hT
  have hs := hNV (finSubsetsIn_mem (omega_mem (M := N)))
  have hf := hNV (finSubsetsIn_mem hW)
  let X := ZFSet.sep (fun n ↦ ∃ s ∈ finSubsetsIn N ZFSet.omega, ∃ F ∈ finSubsetsIn N W,
    ZFSet.pair s F ∈ genericSet (promise hW hc hg) G ∧ n ∈ s) ZFSet.omega
  have hx : X ∈ V := sep_mem_of_definable (by zfdef) omega_mem
  have hinf : IsInfiniteSubOmega X := by
    refine ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩
    obtain ⟨s, hs, F, hF, hp, n, hn, hkn⟩ := arbitrarily_large hW hc hg hG h0 hT he hk
    exact ⟨n, ZFSet.mem_sep.mpr ⟨subset_of_mem_finSubsetsIn omega_mem hs hn, s, hs, F, hF,
      (mem_genericSet hG.subset).mpr hp, hn⟩, hkn⟩
  obtain ⟨α, ha, hno⟩ := hT.2.2.2.2 X ((mem_powersetIn omega_mem).mpr ⟨hx, hinf.1⟩) hinf
  obtain ⟨k, hk, hp⟩ := eventually_promised hW hc hg hG ha
  refine hno ⟨k, hk, fun n hn hkn ↦ ?_⟩
  obtain ⟨hn, t, -, B, -, ht, hnt⟩ := ZFSet.mem_sep.mp hn
  exact (he α ha n hn).mp (hp t B ((mem_genericSet hG.subset).mp ht) n hnt hkn)

end TopologyByExample.Forcing.TowerPoints
