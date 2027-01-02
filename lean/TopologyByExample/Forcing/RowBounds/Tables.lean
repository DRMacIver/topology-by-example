/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Poset
public import TopologyByExample.Forcing.RowBounds.Extension
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading total functions from the generic filter

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- An entry in the union of a filter. -/
def Seen (G : Set ZFSet.{u}) (x y r a : ZFSet.{u}) :=
  ∃ p ∈ G, cell x y r a ∈ p

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] (S : System V) {G : Set ZFSet.{u}}
  {x y r a b : ZFSet.{u}}

theorem unique (hG : IsGeneric S.poset G) (ha : Seen G x y r a) (hb : Seen G x y r b) :
    a = b := by
  obtain ⟨p, hp, hp'⟩ := ha
  obtain ⟨q, hq, hq'⟩ := hb
  obtain ⟨t, ht, htp, htq⟩ := hG.directed hp hq
  exact (S.mem_iff.mp (hG.subset ht)).agree
    ((S.le_iff.mp htp).2.2 hp') ((S.le_iff.mp htq).2.2 hq')

theorem total (hG : IsGeneric S.poset G) (hx : x ∈ aleph2In V) (hy : y ∈ aleph2In V)
    (hr : r ∈ ZFSet.omega) : ∃ a ∈ ZFSet.omega, Seen G x y r a := by
  have hxV := trans aleph2In_mem hx
  have hyV := trans aleph2In_mem hy
  have hrV := trans (omega_mem (M := V)) hr
  obtain ⟨p, hp, ⟨a, ha, hpa⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ∃ a ∈ ZFSet.omega, cell x y r a ∈ p)
    (by unfold cell; zfdef) fun q hq _ ↦ by
      obtain ⟨t, ht, hqt, h⟩ := (S.mem_iff.mp hq).extend hx hy hr
      have ht' := S.mem_iff.mpr ht
      exact ⟨t, ht', S.le_iff.mpr ⟨ht', hq, hqt⟩, h⟩
  exact ⟨a, ha, p, hp, hpa⟩

variable {W : Set ZFSet.{u}} [TransitiveModel W]

theorem upper (hG : IsGeneric S.poset G) (hVW : V ⊆ W)
    (hg : genericSet S.poset G ∈ W) :
    ∃ g ∈ funsIn W (ZFSet.prod (aleph2In V) ZFSet.omega) ZFSet.omega,
      ∀ s ∈ aleph2In V, ∀ k ∈ ZFSet.omega,
        Seen G s k (zfNat 1) (apply g (ZFSet.pair s k)) := by
  have hk := hVW aleph2In_mem
  have h1 := zfNat_mem (M := W) 1
  obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable (prod_mem hk omega_mem) omega_mem
    (P := fun z a ↦ ∃ p ∈ genericSet S.poset G, ZFSet.pair z (ZFSet.pair (zfNat 1) a) ∈ p)
    (by zfdef) fun z hz ↦ by
      obtain ⟨s, hs, k, h', rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, p, hp, he⟩ := S.total hG hs (omega_sub h') (zfNat_mem_omega 1)
      exact ⟨a, ha, p, (mem_genericSet hG.subset).mpr hp, he⟩
  refine ⟨g, (mem_funsIn (prod_mem hk omega_mem) omega_mem).mpr ⟨hgm, hgf⟩,
    fun s hs k hk ↦ ?_⟩
  obtain ⟨p, hp, he⟩ := hgs _ (ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩)
  exact ⟨p, (mem_genericSet hG.subset).mp hp, he⟩

theorem delays (hG : IsGeneric S.poset G) (hVW : V ⊆ W)
    (hg : genericSet S.poset G ∈ W) {i : ZFSet.{u}} (hi : i ∈ aleph2In V) :
    ∃ d ∈ funsIn W (aleph2In V) ZFSet.omega,
      ∀ s ∈ aleph2In V, Seen G i s (zfNat 2) (apply d s) := by
  have hk := hVW aleph2In_mem
  have hiW := trans hk hi
  have h2 := zfNat_mem (M := W) 2
  obtain ⟨d, hdm, hdf, hds⟩ := exists_selector_of_definable hk omega_mem
    (P := fun s w ↦ ∃ p ∈ genericSet S.poset G, cell i s (zfNat 2) w ∈ p)
    (by unfold cell; zfdef) fun s hs ↦ by
      obtain ⟨w, hw, p, hp, he⟩ := S.total hG hi hs (zfNat_mem_omega 2)
      exact ⟨w, hw, p, (mem_genericSet hG.subset).mpr hp, he⟩
  refine ⟨d, (mem_funsIn hk omega_mem).mpr ⟨hdm, hdf⟩, fun s hs ↦ ?_⟩
  obtain ⟨p, hp, he⟩ := hds _ hs
  exact ⟨p, (mem_genericSet hG.subset).mp hp, he⟩

end System

end TopologyByExample.Forcing.RowBounds

end
